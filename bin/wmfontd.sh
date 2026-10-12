#!/system/bin/sh
#
# miuicamera_wmfont - draw the saved photo's watermark with the system font
#
# The watermark baked into the saved JPEG is rendered by the camera provider
# through com.xiaomi.plugin.watermark.so, which only ever loads typefaces from
# /odm/etc/camera/xiaomi/watermark/MiSans-{Regular,Medium,Demibold}.ttf, while
# the on-screen preview uses the normal Android Typeface. Bind-mounting the
# font the user currently has selected over those three files makes both agree.
#
# Resolution order:
#   1. the user font installed by FontManagerService (/data/fonts/files/*/*.ttf),
#      newest first when several are installed
#   2. the sans-serif family from /system/etc/fonts.xml
#
# Domain: see sepolicy/vendor/miuicamera_wmfont.te.

WM=/odm/etc/camera/xiaomi/watermark
STATE=/data/vendor/camera/wmfont.applied

resolve() {
    f=""
    for t in /data/fonts/files/*/*.ttf; do
        [ -e "$t" ] || continue
        [ -z "$f" ] || [ "$t" -nt "$f" ] && f="$t"
    done
    [ -n "$f" ] && { echo "$f"; return; }
    rel=$(sed -n '/<family name="sans-serif">/,/<\/family>/p' /system/etc/fonts.xml \
          | grep -oE '>[A-Za-z0-9_.-]+\.ttf' | head -1 | tr -d '>')
    [ -n "$rel" ] && echo "/system/fonts/$rel"
}

# bind mounts do not survive a reboot, but $STATE (on /data) does - so the
# state file alone would make us skip re-applying after every boot.
mounted() {
    grep -qF " $WM/MiSans-Medium.ttf " /proc/mounts 2>/dev/null
}

apply() {
    SRC="$1"
    [ -f "$SRC" ] || return 1
    [ "$(cat "$STATE" 2>/dev/null)" = "$SRC" ] && mounted && return 0
    for N in Regular Medium Demibold; do
        T="$WM/MiSans-$N.ttf"
        umount "$T" 2>/dev/null
        mount --bind "$SRC" "$T" || return 1
    done
    echo "$SRC" > "$STATE"
    # the provider caches its typefaces in-process
    setprop ctl.restart vendor.qti.camera.provider-service_64
    return 0
}

[ "$1" = "daemon" ] || { apply "$(resolve)"; exit $?; }

# /odm, FontManagerService and the provider all come up late
sleep 25
apply "$(resolve)"
LAST=$(cat "$STATE" 2>/dev/null)

while :; do
    sleep 20
    CUR=$(resolve)
    [ -n "$CUR" ] || continue
    [ "$CUR" = "$LAST" ] && mounted && continue
    apply "$CUR" && LAST="$CUR"
done
