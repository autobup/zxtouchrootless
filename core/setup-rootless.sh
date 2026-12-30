# Runs inside the host package's postinst, as root.
ZX=/var/mobile/Library/ZXTouch
mkdir -p "$ZX/scripts/recording" "$ZX/config/tweak" "$ZX/coreutils/ScriptRuntime"
chown -R mobile:mobile "$ZX"

# Lets scripts started outside the core import the module too.
for packages in /var/jb/usr/lib/python3*/site-packages /var/jb/usr/lib/python3*/dist-packages; do
    [ -d "$packages" ] || continue
    rm -rf "$packages/zxtouch"
    cp -R /var/jb/usr/share/zxtouch/python/zxtouch "$packages/"
done
