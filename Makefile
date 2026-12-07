# OldGo - devkitPro/libctru
# CI installs the 3ds-dev package for libctru and 3dsx_crt0.o.
TARGET      := OldGo
BUILD       := build
SOURCES     := source
DATA        := data
INCLUDES    := include

APP_TITLE       := OldGo
APP_DESCRIPTION := Network profile selector
APP_AUTHOR      := OldTendo

CFLAGS   := -g -Wall -O2 -mword-relocations -ffunction-sections
CXXFLAGS := $(CFLAGS) -fno-rtti -fno-exceptions
LD       := arm-none-eabi-gcc
LDFLAGS  := -specs=3dsx.specs -g
LIBS     := -lctru

.PHONY: all
all: $(TARGET).3dsx

include $(DEVKITARM)/3ds_rules
