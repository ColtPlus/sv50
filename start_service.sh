# For seewo-sv32(rk3588) board: USB power and switch control
if [[ "${FDTFILE}" == "rk3588-seewo-sv32.dtb" ]]; then
    (
        # GPIO operations are critical, but we also add error suppression.
        gpioset 1 25=1 >/dev/null 2>&1
        gpioset 4 26=1 >/dev/null 2>&1
        gpioset 4 27=1 >/dev/null 2>&1
    ) &
    log_message "USB power control GPIOs set for Seewo-SV32."
fi

# For seewo-sv50(rk3588) board: USB power and switch control
if [[ "${FDTFILE}" == "rk3588-seewo-sv50.dtb" ]]; then
    (
        # GPIO operations are critical, but we also add error suppression.
        gpioset 1 25=1 >/dev/null 2>&1
        gpioset 4 26=1 >/dev/null 2>&1
        gpioset 4 27=1 >/dev/null 2>&1
    ) &
    log_message "USB power control GPIOs set for Seewo-SV50."
fi