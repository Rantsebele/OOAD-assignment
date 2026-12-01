#!/bin/bash


# Start virtual display
if ! pgrep -x Xvfb >/dev/null; then
     Xvfb :1 -screen 0 1280x800x24 >/tmp/xvfb.log 2>&1 &
fi

sleep 2

# Start VNC server
if ! pgrep -f "x11vnc.*rfbport 5900" >/dev/null; then
     x11vnc -display :1 -forever -shared -nopw -rfbport 5900 >/tmp/x11vnc.log 2>&1 &
fi

sleep 2

# Start browser connection
if ! pgrep -f "websockify.*6080" >/dev/null; then
websockify --web=/usr/share/novnc 6080 localhost:5900 >/tmp/novnc.log 2>&1 &
fi


echo "Desktop services started."
echo "Open port 6080 and select the browser link."
