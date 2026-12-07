ifeq ($(strip $(DEVKITARM)),)
$(error "Please set DEVKITARM in your environment. export DEVKITARM=<path to>devkitARM")
endif

TOPDIR ?= $(CURDIR)

# OldGo - Nintendo 3DS homebrew
TARGET := OldGo
BUILD := build
SOURCES := source
DATA :=
INCLUDES := include

APP_TITLE := OldGo
APP_DESCRIPTION := Network profile selector
APP_AUTHOR := OldTendo

ARCH := -march=armv6k -mtune=mpcore -mfloat-abi=hard -mtp=soft

CFLAGS := -g -Wall -O2 -mword-relocations -ffunction-sections -fdata-sections $(ARCH)
CFLAGS += -D__3DS__ -I$(DEVKITPRO)/libctru/include
CXXFLAGS := $(CFLAGS) -fno-rtti -fno-exceptions -std=gnu++11
ASFLAGS := -g $(ARCH)

LIBDIRS := $(DEVKITPRO)/libctru/lib
LDFLAGS := -specs=3dsx.specs -g $(ARCH) -L$(DEVKITPRO)/libctru/lib
LIBS := -lctru

# Use the devkitARM GCC driver as linker.
export LD := $(CC)

# Load the 3DS build rules only after all project variables are defined.
include $(DEVKITARM)/3ds_rules

.PHONY: all
all: $(TARGET).3dsx
