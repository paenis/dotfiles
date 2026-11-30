#!/bin/sh
# Toggle the bluetooth controller (bound to a click on the waybar bluetooth module).
if bluetoothctl show | grep -q "Powered: yes"; then
    bluetoothctl power off
else
    bluetoothctl power on
fi
