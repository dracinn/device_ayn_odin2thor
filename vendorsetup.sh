#
# OrangeFox build configuration for AYN Thor (odin2thor)
# Exported vars are visible to GNU make AND the soong plugins regardless
# of BoardConfig parse order - this is the canonical OrangeFox mechanism.
#

# Device identity
export FOX_BUILD_DEVICE=odin2thor
export TARGET_DEVICE=odin2thor
export OF_MAINTAINER="dracinn"

# Thor is a Virtual A/B device with dynamic partitions
export FOX_VIRTUAL_AB_DEVICE=1
export FOX_VANILLA_BUILD=1

# Theme + screen - must be env-visible or soong theme selection fails
export TW_THEME=landscape_hdpi
export DEVICE_RESOLUTION="1920x1080"
export TARGET_SCREEN_WIDTH=1920
export TARGET_SCREEN_HEIGHT=1080
export OF_SCREEN_H=1080
export OF_SCREEN_W=1920
export OF_STATUS_H=60
export OF_STATUS_INDENT_LEFT=48
export OF_STATUS_INDENT_RIGHT=48
export OF_HIDE_NOTCH=1
export OF_CLOCK_POS=1

# Tools to include
export FOX_USE_NANO_EDITOR=1
export FOX_USE_TAR_BINARY=1
export FOX_USE_ZIP_BINARY=1
export FOX_USE_SED_BINARY=1
export FOX_USE_XZ_UTILS=1
export FOX_REPLACE_BUSYBOX_PS=1

# Behaviour
export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
export OF_DONT_PATCH_ENCRYPTED_DEVICE=1
export FOX_USE_TWRP_RECOVERY_IMAGE_BUILDER=1
export OF_USE_LATEST_MAGISK=1

# Thor display orientation: portrait-native panel, rotate 90 for landscape handheld
# (LineageOS thor recovery uses ROTATION_RIGHT; runtime override: persist.twrp.rotation)
export TW_ROTATION=90
export RECOVERY_TOUCHSCREEN_SWAP_XY=true
export RECOVERY_TOUCHSCREEN_FLIP_X=true
export TW_BRIGHTNESS_PATH='"/sys/class/backlight/ae96000.dsi.0/brightness"'
export TW_SUPPORT_INPUT_AIDL_HAPTICS=true
export TW_SUPPORT_INPUT_AIDL_HAPTICS_FIX_OFF=true
