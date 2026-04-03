# Toolchain paths
TOOLCHAIN_DIR := C:/ST/STM32CubeIDE_2.1.1/STM32CubeIDE/plugins/com.st.stm32cube.ide.mcu.externaltools.gnu-tools-for-stm32.14.3.rel1.win32_1.0.100.202602081740/tools/bin
MAKE_DIR      := C:/ST/STM32CubeIDE_2.1.1/STM32CubeIDE/plugins/com.st.stm32cube.ide.mcu.externaltools.make.win32_2.2.100.202601091506/tools/bin
PROGRAMMER    := C:/Program Files/STMicroelectronics/STM32Cube/STM32CubeProgrammer/bin/STM32_Programmer_CLI.exe

BUILD_DIR := Debug
ELF       := $(BUILD_DIR)/HelloWorldG431KB_Mx.elf

export PATH := $(TOOLCHAIN_DIR):$(MAKE_DIR):$(PATH)
MAKE := $(MAKE_DIR)/make.exe

# ---------------------------------------------------------------
# Build targets
# ---------------------------------------------------------------
.PHONY: all build clean flash erase reset

all: build

build:
	$(MAKE) -C $(BUILD_DIR) all

clean:
	$(MAKE) -C $(BUILD_DIR) clean

# ---------------------------------------------------------------
# Flash / debug targets (ST-Link required)
# ---------------------------------------------------------------
flash: build
	"$(PROGRAMMER)" -c port=SWD -w $(ELF) -v -rst

erase:
	"$(PROGRAMMER)" -c port=SWD -e all

reset:
	"$(PROGRAMMER)" -c port=SWD -rst
