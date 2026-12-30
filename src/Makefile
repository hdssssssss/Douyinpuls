TARGET := iphone:clang:latest:15.0
ARCHS := arm64
THEOS_PACKAGE_SCHEME ?= rootless
INSTALL_TARGET_PROCESSES := Aweme

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := DouyinPlus
DouyinPlus_FILES := Tweak.xm Sources/DPConfirmCoordinator.m Sources/DPVideoProgressView.m Sources/DPMediaExporter.m Sources/DPSettings.m
DouyinPlus_CFLAGS := -fobjc-arc -Wno-deprecated-declarations
DouyinPlus_FRAMEWORKS := UIKit Foundation AVFoundation Photos
DouyinPlus_LIBRARIES :=

include $(THEOS_MAKE_PATH)/tweak.mk

after-package::
	@mkdir -p build
	@cp -f $(THEOS_OBJ_DIR)/$(TWEAK_NAME).dylib build/DouyinPlus.dylib 2>/dev/null || true
