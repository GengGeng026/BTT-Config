#!/bin/bash

status=$(blueutil --power)

if [ "$status" = "1" ]; then
    # 藍牙目前 ON → 關閉
    blueutil --power 0
    echo "Bluetooth OFF"
else
    # 藍牙目前 OFF → 開啟
    blueutil --power 1
    echo "Bluetooth ON"
fi
