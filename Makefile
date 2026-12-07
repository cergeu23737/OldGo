# OldGo - devkitPro/libctru
TARGET      := OldGo
BUILD       := build
SOURCES     := source
DATA        := data

# Define the library path explicitly for CI and local devkitPro installs.
CTRULIB     := $(DEVKITPRO)/libctru
INCLUDES    := include $(CTRULIB)/include
LIBDIRS     := $(CTRULIB)

APP_TITLE       := OldGo
APP_DESCRIPTION := Network profile selector
APP_AUTHOR      := OldTendo

CFLAGS   := -g -Wall -O2 -mword-relocations -ffunction-sections
CXXFLAGS := $(CFLAGS) -fno-rtti -fno-exceptions
LDFLAGS  := -specs=3dsx.specs -g
LIBS     := -lctru

.PHONY: all
all: $(TARGET).3dsx

include $(DEVKITARM)/3ds_rules

# Use the GCC driver so devkitARM's 3DS specs and runtime libraries are applied.
override LD := $(DEVKITARM)/bin/arm-none-eabi-gcc
