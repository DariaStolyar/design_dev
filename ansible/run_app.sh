#!/bin/sh
set -eu
cd /home/deploy
if [ -f app.pid ] && kill -0 "$(cat app.pid)" 2>/dev/null; then
    [ "$1" = restart ] || exit 0
    pid=$(cat app.pid)
    kill "$pid"
    for attempt in 1 2 3 4 5 6 7 8 9 10; do
        kill -0 "$pid" 2>/dev/null || break
        sleep 1
    done
    if kill -0 "$pid" 2>/dev/null; then exit 1; fi
fi
nohup java -jar app.jar </dev/null >app.log 2>&1 &
echo $! >app.pid
