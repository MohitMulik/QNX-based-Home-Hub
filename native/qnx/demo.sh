#!/bin/sh
# Trigger a SIMULATED scenario in the running hubd_bridge (run on the QNX target).
case "$1" in
    co)     slay -s SIGUSR1 hubd_bridge ;;
    smoke)  slay -s SIGUSR2 hubd_bridge ;;
    normal) slay -s SIGHUP hubd_bridge ;;
    *)      echo "usage: demo co|smoke|normal"; exit 2 ;;
esac
sleep 1 # let the program print before the shell prompt returns
exit 0
