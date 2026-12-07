.SUFFIXES:

ifeq ($(strip $(DEVKITARM)),)
$(error "Please set DEVKITARM in your environment. export DEVKITARM=<path to>devkitARM")
endif

TOPDIR ?= $(CURDIR)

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
ASFLAGS := -g $(ARCH)

# libctru is installed from source in CI, so CTRULIB is not exported there.
LIBDIRS := $(DEVKITPRO)/libctru/lib
LDFLAGS := -specs=3dsx.specs -g $(ARCH) -L$(DEVKITPRO)/libctru/lib
CFLAGS += -I$(DEVKITPRO)/libctru/include
LIBS := -lctru

# devkitARM's 3DS rules invoke $(LD) directly. Use the GCC driver so
# compiler options such as -mtp=soft and the 3DS specs are interpreted.
export LD := $(CC)

.PHONY: all
all: $(TARGET).3dsx
