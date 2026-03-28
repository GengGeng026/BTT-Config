#!/bin/bash
status=$(blueutil --power)
if [ "$status" = "1" ]; then
    blueutil --power 0
    echo "Bluetooth OFF"
else
    blueutil --power 1
    echo "Bluetooth ON"
fi
