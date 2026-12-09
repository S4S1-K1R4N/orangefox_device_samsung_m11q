#
# OrangeFox Recovery environment setup for Samsung Galaxy M11 (m11q)
#

FDEVICE="m11q"

fox_get_target_device() {
    local chkdev
    chkdev=$(echo "$BASH_SOURCE" | grep -w "$FDEVICE")
    if [ -n "$chkdev" ]; then
        FOX_BUILD_DEVICE="$FDEVICE"
    else
        chkdev=$(set | grep BASH_ARGV | grep -w "$FDEVICE")
        [ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
    fi
}

if [ -z "$1" -a -z "$FOX_BUILD_DEVICE" ]; then
    fox_get_target_device
fi

if [ "$1" = "$FDEVICE" -o "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
    export TW_DEFAULT_LANGUAGE="en"
    export LC_ALL="C"
    export ALLOW_MISSING_DEPENDENCIES=true

    export FOX_BUILD_DEVICE="m11q"
    export FOX_MAINTAINER_PATCH_VERSION="1"
    export FOX_BUILD_TYPE="Unofficial"
    export OF_MAINTAINER="sasi"

    # Kernel / Prebuilt
    export OF_FORCE_PREBUILT_KERNEL=1

    # Dynamic Partitions (SM-M115F)
    export FOX_RECOVERY_SYSTEM_PARTITION="/dev/block/mapper/system"
    export FOX_RECOVERY_VENDOR_PARTITION="/dev/block/mapper/vendor"
    export OF_DYNAMIC_FULL_SIZE=4395630592

    # Screen & Punch-hole notch settings for Galaxy M11 (720x1560 -> 1080x2340 theme space)
    export OF_SCREEN_H=2340
    export OF_STATUS_H=108
    export OF_STATUS_INDENT_LEFT=144
    export OF_STATUS_INDENT_RIGHT=48
    export OF_HIDE_NOTCH=0
    export OF_CLOCK_POS=0
    export OF_ALLOW_DISABLE_NAVBAR=0

    # OrangeFox features & tools
    export FOX_USE_TWRP_RECOVERY_IMAGE_BUILDER=1
    export OF_TWRP_COMPATIBILITY_MODE=1
    export OF_USE_MAGISKBOOT=1
    export OF_USE_MAGISKBOOT_FOR_ALL_PATCHES=1
    export OF_DONT_PATCH_ENCRYPTED_DEVICE=1
    export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
    export OF_SKIP_MULTIUSER_FOLDERS_BACKUP=1
    export OF_FIX_OTA_UPDATE_MANUAL_FLASH_ERROR=1
    export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
    export OF_NO_MIUI_PATCH_WARNING=1
    export OF_PATCH_AVB20=1
    export OF_SUPPORT_VBMETA_AVB2_PATCHING=1
    export OF_FLASHLIGHT_ENABLE=0
    export FOX_DELETE_AROMAFM=1
    export FOX_USE_BASH_SHELL=1
    export FOX_ASH_IS_BASH=1
    export FOX_USE_TAR_BINARY=1
    export FOX_USE_SED_BINARY=1
    export FOX_USE_XZ_UTILS=1
    export FOX_USE_NANO_EDITOR=1
fi
