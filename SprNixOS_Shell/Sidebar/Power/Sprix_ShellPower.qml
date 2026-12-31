import Quickshell
import Quickshell.Services.UPower

import QtQuick

QtObject {

    readonly property string batIcon: {
        if (UPower.displayDevice.ready) {
            return Quickshell.iconPath(UPower.displayDevice.iconName)
        } else {
            return Quickshell.iconPath("battery-missing-symbolic")
        }
    }

    readonly property string percent: {
        if (UPower.displayDevice.ready) {
            return (UPower.displayDevice.percentage * 100).toFixed(0).toString() + "%"
        } else {
            return "?"
        }
    }

    readonly property string profileIcon: {
        switch (PowerProfiles.profile) {
            case PowerProfile.PowerSaver:
                return Quickshell.iconPath("power-profile-power-saver-symbolic")
            case PowerProfile.Balanced:
                return Quickshell.iconPath("power-profile-balanced-symbolic")
            case PowerProfile.Performance:
                return Quickshell.iconPath("power-profile-performance-symbolic")
        }
    }

    readonly property bool showBat: {
        if (UPower.displayDevice.ready) {
            return UPower.displayDevice.isLaptopBattery
        } else {
            return true
        }
    }

}