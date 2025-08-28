#!/bin/bash

# Ensure the directory for the system bus socket exists
# This is no longer necessary since we will be using the host's socket.
# mkdir -p /run/dbus

# Remove the container's avahi-daemon startup
# We will use the host's avahi-daemon instead.
# dbus-daemon --system --nofork &
# sleep 2
# echo "Starting avahi-daemon..."
# avahi-daemon --debug > /dev/stdout 2>&1 &
# sleep 3
# if pgrep -x avahi-daemon > /dev/null; then
#     echo "avahi-daemon started successfully."
# else
#     echo "Failed to start avahi-daemon. Please review the output above for errors."
#     exit 1
# fi

echo "Starting Airfoil Speakers..."
# Launch Airfoil Speakers. The D-Bus socket will be mounted by Podman.
/usr/bin/airfoilspeakers --bypass-avahi-check &

# Wait for the process to finish and capture its exit code
wait $!

# This echo statement will only run if airfoil speakers exits
echo "Airfoil speakers exited with status: $?"
