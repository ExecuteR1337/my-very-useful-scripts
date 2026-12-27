#!/bin/bash

# manually set up mouse (now with name, not id as they could change at runtime) and touchpad scroll values at startup
sleep 1
xinput set-prop "Logitech G203 LIGHTSYNC Gaming Mouse" "libinput Accel Speed" 0.35
xinput set-prop "Logitech G203 LIGHTSYNC Gaming Mouse" "libinput Accel Profile Enabled" 0 1
xinput set-prop "ELAN0735:00 04F3:316C Touchpad" "libinput Scrolling Pixel Distance" 20

# start piper and close immediately for shortcuts to work
# this could be done headless and prettier, but i dont really care
piper &
sleep 1
pkill  piper

# i know i should have done a separate file but who cares
# below thing removes the annoying tmp files of bash history if any
find /home/exekuter -maxdepth 1 -name ".bash_history-*.tmp" -delete

# why split to current and old? strange people...
rm -f /home/exekuter/.xsession-errors.old
