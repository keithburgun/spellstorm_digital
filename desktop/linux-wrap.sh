#!/bin/sh
# Wraps the Linux Steam build's executable so Chromium always starts with --no-sandbox.
# Inside Steam's Linux runtime containers the sandbox can't start, and the switch has to be on the real command line:
# setting it from main.js is too late for the zygote, and the game's renderer then crashes at startup.
# Usage: linux-wrap.sh <linux-unpacked folder>
set -e
D="$1"
test -x "$D/spellstorm" && ! grep -q 'spellstorm.bin' "$D/spellstorm"
mv "$D/spellstorm" "$D/spellstorm.bin"
cat > "$D/spellstorm" <<'SH'
#!/bin/sh
here=$(dirname "$(readlink -f "$0")")
exec "$here/spellstorm.bin" --no-sandbox "$@"
SH
chmod +x "$D/spellstorm"
