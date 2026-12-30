# Runs inside the host package's postinst, as root.
# SpringBoard uses the real /var, which this shell sees under /rootfs. Python sees the jbroot's own /var.
REAL=/rootfs/var/mobile/Library/ZXTouch
SEEN=/var/mobile/Library/ZXTouch
mkdir -p "$REAL/scripts/recording" "$REAL/config/tweak" "$REAL/coreutils/ScriptRuntime"

# Both must reach the same files, so the jbroot's folder becomes a link to the real one.
: > "$REAL/.zx-path-probe"
if [ ! -e "$SEEN/.zx-path-probe" ]; then
    # Files an earlier install left there move over first; if that fails they stay.
    if [ -d "$SEEN" ] && [ ! -L "$SEEN" ]; then
        cp -Rf "$SEEN/." "$REAL/" && rm -rf "$SEEN"
    fi
    if [ ! -d "$SEEN" ] || [ -L "$SEEN" ]; then
        rm -f "$SEEN"
        mkdir -p /var/mobile/Library
        # iOS follows the link from the real root, so its text is the real path.
        ln -s /var/mobile/Library/ZXTouch "$SEEN"
    fi
    [ -e "$SEEN/.zx-path-probe" ] || echo "AppTouch: Python scripts cannot see $REAL" >&2
fi
rm -f "$REAL/.zx-path-probe"
chown -R mobile:mobile "$REAL"

# Lets scripts started outside the core import the module too.
for packages in /usr/lib/python3*/site-packages /usr/lib/python3*/dist-packages; do
    [ -d "$packages" ] || continue
    rm -rf "$packages/zxtouch"
    cp -R /usr/share/zxtouch/python/zxtouch "$packages/"
done
