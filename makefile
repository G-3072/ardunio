MCU := atmega328p
F_CPU := 16000000UL
CC := avr-gcc
OBJCOPY := avr-objcopy

CFLAGS := -mmcu=${MCU} -DF_CPU=${F_CPU} -ffreestanding -Os -Wall
ASFLAGS := -mmcu=${MCU} 
LDFLAGS := -mmcu=${MCU} -nostdlib -nostartfiles -ffreestanding -T atmega328p.ld

MAC_PORT = /dev/cu.usbserial-A5069RR4
LINUX_PORT = /dev/<name>
TARGET = out

SOURCEDIR := src
BUILD_DIR := bin
INC_DIRS := ${filter %/include, ${shell find ${SOURCEDIR} -type d}}
INC_FLAGS := ${addprefix -i,${INC_DIRS}} 

CSRCS := ${shell find ${SOURCEDIR} -name '*.c'}
ASRCS := ${shell find ${SOURCEDIR} -name '*.s'}
APSRCS := ${shell find ${SOURCEDIR} -name '*.S'}

OBJECTS := ${CSRCS:%=${BUILD_DIR}/%.o} ${ASRCS:%=${BUILD_DIR}/%.o} ${APSRCS:%=${BUILD_DIR}/%.o}

${BUILD_DIR}/${TARGET}.hex: ${BUILD_DIR}/${TARGET}
	${OBJCOPY} -O ihex ${BUILD_DIR}/${TARGET} ${BUILD_DIR}/${TARGET}.hex

${BUILD_DIR}/${TARGET}: ${OBJECTS}
	${CC} ${OBJECTS} -o $@ ${LDFLAGS}

${BUILD_DIR}/%.c.o: %.c 
	mkdir -p ${dir $@}
	${CC} ${CFLAGS} -c $< -o $@

${BUILD_DIR}/%.s.o: %.s
	mkdir -p ${dir ${@}}
	${CC} ${ASFLAGS} -c $< -o $@

${BUILD_DIR}/%.S.o: %.S
	mkdir -p ${dir ${@}}
	${CC} ${ASFLAGS} -c $< -o $@

fmac: bin/${TARGET}.hex
	avrdude -C avrdude.conf -v -p atmega328p -c arduino -P ${MAC_PORT} -b 115200 -U flash:w:bin/${TARGET}.hex:i

flnx: bin/${TARGET}.hex
	avrdude -C avrdude.conf -v -p atmega328p -c arduino -P ${LINUX_PORT} -b 115200 -U flash:w:bin/${TARGET}.hex:i

clean:
	rm -rf ${BUILD_DIR}
