#
# Copyright (C) 2023 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Building with minimal manifest
ALLOW_MISSING_DEPENDENCIES := true

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := kryo

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := $(TARGET_ARCH_VARIANT)
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := $(TARGET_CPU_VARIANT)

# Power
ENABLE_CPUSETS := true
ENABLE_SCHEDBOOST := true

# Bootloader
PRODUCT_PLATFORM := kalama
TARGET_BOOTLOADER_BOARD_NAME := odin2thor
TARGET_NO_BOOTLOADER := true
TARGET_USES_UEFI := true

# Platform
TARGET_BOARD_PLATFORM := ayn_sm8550
TARGET_BOARD_PLATFORM_GPU := qcom-adreno740
QCOM_BOARD_PLATFORMS += ayn_sm8550
#BOARD_USES_QCOM_HARDWARE := true

# Kernel
BOARD_KERNEL_PAGESIZE         := 4096
TARGET_KERNEL_ARCH            := arm64
TARGET_KERNEL_HEADER_ARCH     := arm64
BOARD_KERNEL_IMAGE_NAME       := Image
BOARD_BOOT_HEADER_VERSION     := 4
TARGET_KERNEL_CLANG_COMPILE   := true
TARGET_PREBUILT_KERNEL        := $(DEVICE_PATH)/prebuilt/kernel_empty
BOARD_MKBOOTIMG_ARGS          += --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS          += --pagesize $(BOARD_KERNEL_PAGESIZE)

# Ramdisk use lz4
BOARD_RAMDISK_USE_LZ4 := true

# A/B
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE := true
BOARD_BUILD_SYSTEM_ROOT_IMAGE := false

AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    boot \
    init_boot \
    vendor_boot \
    dtbo \
    vbmeta \
    vbmeta_system \
    odm \
    product \
    system \
    system_ext \
    system_dlkm \
    vendor \
    vendor_dlkm

# Verified Boot
BOARD_AVB_ENABLE := true

# Partitions
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 104857600

# Dynamic Partition
BOARD_SUPER_PARTITION_SIZE := 9653190656
BOARD_SUPER_PARTITION_GROUPS := qti_dynamic_partitions
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 9648996352
BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST := system system_ext product vendor vendor_dlkm odm

BOARD_PARTITION_LIST := $(call to-upper, $(BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST))
$(foreach p, $(BOARD_PARTITION_LIST), $(eval BOARD_$(p)IMAGE_FILE_SYSTEM_TYPE := ext4))
$(foreach p, $(BOARD_PARTITION_LIST), $(eval TARGET_COPY_OUT_$(p) := $(call to-lower, $(p))))

BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs

# File systems
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_USES_VENDOR_DLKMIMAGE := true

# Workaround for error copying vendor files to recovery ramdisk
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor

# Recovery
BOARD_HAS_LARGE_FILESYSTEM := true
TARGET_RECOVERY_PIXEL_FORMAT := "RGBX_8888"

# Crypto
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
BOARD_USES_QCOM_FBE_DECRYPTION := true
BOARD_USES_METADATA_PARTITION := true
TW_USE_FSCRYPT_POLICY := 2
PLATFORM_VERSION := 13
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)
PLATFORM_SECURITY_PATCH := 2099-12-31
VENDOR_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
BOOT_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)

# Tool
TW_INCLUDE_REPACKTOOLS := true
TW_INCLUDE_RESETPROP := true
TW_INCLUDE_LIBRESETPROP := true

# Debug
TARGET_USES_LOGD := true
TWRP_INCLUDE_LOGCAT := true

# Fastbootd
TW_INCLUDE_FASTBOOTD := true

# Other TWRP Configurations
TW_THEME := landscape_hdpi
TW_FRAMERATE := 120
RECOVERY_SDCARD_ON_DATA := true
TARGET_RECOVERY_QCOM_RTC_FIX := true
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_INCLUDE_NTFS_3G := true
TW_NO_EXFAT_FUSE := true
TW_USE_TOOLBOX := true
TARGET_USES_MKE2FS := true
TW_INCLUDE_FUSE_EXFAT := true
TW_INCLUDE_FUSE_NTFS := true
# Thor top panel is portrait-native 1080x1920; rotate 90 for landscape handheld use
# (matches LineageOS ro.minui.default_rotation ROTATION_RIGHT for thor)
TW_ROTATION := 90
RECOVERY_TOUCHSCREEN_SWAP_XY := true
RECOVERY_TOUCHSCREEN_FLIP_X := true
# Blacklist bottom-screen touch (focaltech ft5452); top screen is synaptics_dsx
TW_INPUT_BLACKLIST := "generic ft5452\x0ageneric ft5452 (8d)\x0afts_ts"
TW_BRIGHTNESS_PATH := "/sys/class/backlight/ae96000.dsi.0/brightness"
TW_MAX_BRIGHTNESS := 2047
TW_EXTRA_LANGUAGES := true
TW_DEFAULT_LANGUAGE := en_US
TW_DEFAULT_BRIGHTNESS := 200
TW_EXCLUDE_APEX := true
TW_HAS_EDL_MODE := true
# Haptic
TW_SUPPORT_INPUT_AIDL_HAPTICS := true
TW_SUPPORT_INPUT_AIDL_HAPTICS_FQNAME := "IVibrator/default"
TW_SUPPORT_INPUT_AIDL_HAPTICS_FIX_OFF := true
TW_USE_SERIALNO_PROPERTY_FOR_DEVICE_ID := true
TW_LOAD_VENDOR_MODULES := "arm_smmu.ko bcl_pmic5.ko bwmon.ko c1dcvs_scmi.ko c1dcvs_vendor.ko clk-rpmh.ko cpu_hotplug.ko dispcc-kalama.ko gcc-kalama.ko gh_ctrl.ko gh_virt_wdt.ko gunyah.ko mem_buf.ko mem-hooks.ko memory_dump_v2.ko msm_qmp.ko nvme.ko nvmem_qcom-spmi-sdam.ko phy-qcom-ufs-qmp-v4-kalama.ko pinctrl-kalama.ko pmu_scmi.ko pmu_vendor.ko qcom_cpu_vendor_hooks.ko qcom-dload-mode.ko qcom_hwspinlock.ko qcom_ipcc.ko qcom_logbuf_vh.ko qcom-pdc.ko qcom-reboot-reason.ko qcom_rimps.ko qcom-spmi-pmic.ko qcom_tsens.ko qnoc-kalama.ko rpmh-regulator.ko rtc-pm8xxx.ko sdhci-msm.ko spmi-pmic-arb.ko stub-regulator.ko tcsrcc-kalama.ko thermal_pause.ko ufs_qcom.ko videocc-kalama.ko adsp_sleepmon.ko bam_dma.ko bcl_soc.ko boot_stats.ko cdsp-loader.ko cdsprm.ko core_hang_detect.ko cpu_voltage_cooling.ko ddr_cdev.ko dmesg_dumper.ko ehset.ko eud.ko frpc-adsprpc.ko gh_tlmm_vm_mem_access.ko glink_pkt.ko glink_probe.ko gpucc-kalama.ko hvc_gunyah.ko i3c-master-msm-geni.ko leds-qti-tri-led.ko pwm-qti-lpg.ko ayn-miniled.ko display-connector.ko lontium-lt8912b.ko max31760_fan.ko memlat_scmi.ko memlat_vendor.ko microdump_collector.ko msm_drm.ko msm_geni_serial.ko msm_lmh_dcvs.ko msm_memshare.ko msm_sharedmem.ko msm_show_epoch.ko msm_show_resume_irq.ko msm_sysstats.ko nvmem_qfprom.ko qti_battery_charger.ko phy-generic.ko phy-msm-m31-eusb2.ko phy-msm-snps-eusb2.ko phy-msm-ssusb-qmp.ko phy-qcom-emu.ko pinctrl-spmi-gpio.ko pinctrl-spmi-mpp.ko pm8941-pwrkey.ko pmic-pon-log.ko policy_engine.ko qcom_edac.ko qcom-hv-haptics.ko qcom_lpm.ko qcom-pon.ko qcom_q6v5_pas.ko qcom-spmi-adc5-gen3.ko qcom-spmi-temp-alarm.ko qrtr-gunyah.ko qrtr-mhi.ko qrtr-smd.ko qsee_ipc_irq_bridge.ko qti_cpufreq_cdev.ko qti_devfreq_cdev.ko qti-fixed-regulator.ko qti-ocp-notifier.ko qti_qmi_cdev.ko qti_qmi_sensor_v2.ko qti_userspace_cdev.ko repeater-i2c-eusb2.ko repeater-qti-pmic-eusb2.ko rq_stats.ko sdpm_clk.ko sg.ko smcinvoke_dlkm.ko smp2p.ko smp2p_sleepstate.ko spcom.ko spi-msm-geni.ko spss_utils.ko qts.ko focaltech_fts.ko hynitron.ko synaptics_dsx.ko moorechip-joystick.ko thor-gamepad.ko leds-htr3212.ko leds-sn3112.ko synx-driver.ko sysmon_subsystem_stats.ko sys_pm_vx.ko usb_f_ccid.ko usb_f_cdev.ko usb_f_diag.ko usb_f_gsi.ko usbmon.ko adsp_loader_dlkm.ko"
TW_CUSTOM_CPU_TEMP_PATH := "/sys/class/thermal/thermal_zone35/temp"
TW_BATTERY_SYSFS_WAIT_SECONDS := 6
TW_BACKUP_EXCLUSIONS := /data/fonts
TW_DEVICE_VERSION := AYN_THOR-A13-evoX
