local arduino_usb_serial_number_mac = ''

local upload = function (platform)
    local arduino_dev
    if platform == 'mac' then
        arduino_dev = '-P cu.usbserial-A5069RR4 '
    elseif platform == 'ubuntu' then
        arduino_dev = '-P <usb device>'
    else
        print('invalid platform')
        return
    end

    local avrdude_args = "-C ${workspaceFolder}/avrdude.conf " ..
    "-v " ..
    "-p atmega328p " ..
    "-c ardunio " ..
    arduino_dev ..
    "-b 115200 " ..
    "-U flash:w:${workspaceFolder}/bin/out.hex:i"
end


upload('mac')
