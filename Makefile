.SUFFIXES:

ifeq ($(strip $(DEVKITARM)),)
$(error "Please set DEVKITARM in your environment. export DEVKITARM=<path to>devkitARM)
endif

include $(DEVKITARM)/3ds_rules

# OldGo - Nintendo 3DS homebrew
TARGET := OldGo
BUILD := build
SOURCES := source
DATA := data
INCLUDES := include

APP_TITLE := OldGo
APP_DESCRIPTION := Network profile selector
APP_AUTHOR := OldTendo

ARCH := -march=armv6k -mtune=mpcore -mfloat-abi=hard -mtp=soft

CFLAGS := -g -Wall -O2 -mword-relocations -ffunction-sections -fdata-sections $(ARCH)
CFLAGS += $(INCLUDE) -D__3DS__
CXXFLAGS := $(CFLAGS) -fno-rtti -fno-exceptions -std=gnu++11
ASFLAGS := -g $(ARCH) $(INCLUDE)

# LIBDIRS entries must be the parent directory containing include/ and lib/.
LIBDIRS := $(CTRULIB)

LDFLAGS := -specs=3dsx.specs -g $(ARCH)
LIBS := -lctru

.PHONY: all
all: $(TARGET).3dsx
