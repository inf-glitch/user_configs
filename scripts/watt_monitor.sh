#!/bin/bash

RAPL_DIR="/sys/class/powercap/intel-rapl:0"
MAX_ENERGY=$(<"$RAPL_DIR/max_energy_range_uj")
last=$(<"$RAPL_DIR/energy_uj")

while sleep 1; do
    x=$(<"$RAPL_DIR/energy_uj")
    diff=$((x - last))
    (( diff < 0 )) && diff=$((diff + MAX_ENERGY))

    # Convert microwatts to hundredths of a watt (with rounding)
    centiwatts=$(( (diff + 5000) / 10000 ))
    printf "%d.%02d W\n" $((centiwatts / 100)) $((centiwatts % 100))

    last=$x
done

