TARGET := iphone:clang:latest:15.1
ARCHS := arm64
THEOS ?= $(HOME)/theos

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = FacebookBackgroundMusic
FacebookBackgroundMusic_FILES = BackgroundMusic.xm
FacebookBackgroundMusic_CFLAGS = -fobjc-arc
FacebookBackgroundMusic_FRAMEWORKS = AVFoundation

include $(THEOS_MAKE_PATH)/tweak.mk
