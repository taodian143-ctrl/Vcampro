THEOS_PACKAGE_SCHEME = rootless
ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:15.0
include $(THEOS)/makefiles/common.mk
TWEAK_NAME = VCamPro
VCamPro_FILES = Tweak.xm
VCamPro_CFLAGS = -fobjc-arc
VCamPro_FRAMEWORKS = UIKit AVFoundation AVKit
include $(THEOS_MAKE_PATH)/tweak.mk
BUNDLE_NAME = VCamProPrefs
VCamProPrefs_FILES = PreferenceBundle/VCamRootListController.m
VCamProPrefs_FRAMEWORKS = UIKit
VCamProPrefs_PRIVATE_FRAMEWORKS = Preferences
VCamProPrefs_INSTALL_PATH = /Library/PreferenceBundles
VCamProPrefs_CFLAGS = -fobjc-arc
include $(THEOS_MAKE_PATH)/bundle.mk
