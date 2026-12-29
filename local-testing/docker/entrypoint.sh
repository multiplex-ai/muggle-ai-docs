#!/usr/bin/env bash
# Gives Studio what a desktop session would: an X display, a D-Bus session and an unlocked keyring.
set -euo pipefail

export DISPLAY="${DISPLAY:-:99}"
display_number="${DISPLAY#:}"

Xvfb "${DISPLAY}" -screen 0 1920x1080x24 -nolisten tcp >/tmp/xvfb.log 2>&1 &
for _ in $(seq 1 50); do
  [ -S "/tmp/.X11-unix/X${display_number}" ] && break
  sleep 0.1
done
xdpyinfo >/dev/null

eval "$(dbus-launch --sh-syntax)"
export DBUS_SESSION_BUS_ADDRESS

# keytar reads Studio's refresh token through libsecret; a container has no login to unlock the keyring, so unlock it with an empty password.
mkdir -p "${HOME}/.local/share/keyrings"
eval "$(printf '\n' | gnome-keyring-daemon --unlock --components=secrets)"
eval "$(printf '\n' | gnome-keyring-daemon --start --components=secrets)"
export GNOME_KEYRING_CONTROL

exec "$@"
