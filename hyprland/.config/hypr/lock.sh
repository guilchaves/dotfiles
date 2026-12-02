#!/usr/bin/env bash
# Lock the session with hyprlock and turn the monitors off (DPMS) 5 minutes
# after locking, keeping them off until you come back to unlock.
#
# Why the loop instead of a single `dpms off`:
# On Hyprland 0.56.2 the compositor re-enables DPMS ~30s after `dpms off`
# whenever a lock surface (hyprlock) is mapped — with no input at all. See
# hyprwm/Hyprland#16222. hyprlock's own periodic clock repaint adds to this.
# So a one-shot `dpms off` does not stick while locked; we re-assert it on a
# short timer and stop as soon as there is real input again.
#
# How we know there was real input: hypridle stamps $WAKE_FLAG on the first
# input after any idle stretch (see the "watchdog signal" listener in
# hypridle.conf). The compositor's spurious wake is NOT input, so it never
# touches the stamp; a genuine unlock attempt does. The loop stops once the
# stamp is newer than this lock, so it never fights you while you type your
# password.

set -uo pipefail

WAKE_FLAG="${XDG_RUNTIME_DIR:-/tmp}/hypr-lock-input"

# Don't stack lock instances / watchdogs.
if pidof hyprlock >/dev/null 2>&1; then
    exit 0
fi

LOCK_TIME=$(date +%s)
hyprlock &

# Detached watchdog: survives this script exiting, keyed to the actual lock.
setsid -f bash -c '
    lock_time=$1
    wake_flag=$2

    sleep 300   # 5 minutes after locking

    while pidof hyprlock >/dev/null 2>&1; do
        # Stop the moment there was genuine input after we locked, so we
        # never blank the screen while you are trying to unlock.
        if [ -e "$wake_flag" ]; then
            stamp=$(stat -c %Y "$wake_flag" 2>/dev/null || echo 0)
            [ "$stamp" -gt "$((lock_time + 5))" ] && break
        fi
        # Counteract the compositor waking the panel back up (#16222).
        if hyprctl monitors 2>/dev/null | grep -q "dpmsStatus: 1"; then
            hyprctl dispatch dpms off
        fi
        sleep 5
    done
' _ "$LOCK_TIME" "$WAKE_FLAG" >/dev/null 2>&1
