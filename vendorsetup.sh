#
# OrangeFox build configuration for AYN Thor (odin2thor)
#

# Device identity
export FOX_BUILD_DEVICE=odin2thor
export TARGET_DEVICE=odin2thor
export OF_MAINTAINER="dracinn"

# Thor is a Virtual A/B device with dynamic partitions
export FOX_VIRTUAL_AB_DEVICE=1
export FOX_VANILLA_BUILD=1

# Recovery sits in a dedicated recovery partition (no kernel inside,
# kernel comes from boot chain) -> recoveryimage target
export FOX_USE_NANO_EDITOR=1
export FOX_USE_TAR_BINARY=1
export FOX_USE_ZIP_BINARY=1
export FOX_USE_SED_BINARY=1
export FOX_USE_XZ_UTILS=1
export FOX_REPLACE_BUSYBOX_PS=1

# No decryption support on this platform (Qualcomm wrapped-key FBE)
export OF_SKIP_FBE_DECRYPTION=1
export OF_NO_RELOAD_AFTER_DECRYPTION=1

# UI
export FOX_THEME=landscape_hdpi
export OF_SCREEN_H=1080
export OF_STATUS_H=60
export OF_STATUS_INDENT_LEFT=48
export OF_STATUS_INDENT_RIGHT=48
export OF_HIDE_NOTCH=1
export OF_CLOCK_POS=1

# behaviour
export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
export OF_DONT_PATCH_ENCRYPTED_DEVICE=1
export FOX_USE_TWRP_RECOVERY_IMAGE_BUILDER=1
export OF_USE_LATEST_MAGISK=1
