import Quickshell
import Quickshell.Services.UPower

import QtQuick
import QtQuick.Layouts

import ".."
import "../.."

Sprix_SidebarBtn {
  id: root

  visible: power_source.showBat

  // panel: Sprix_Sidebar_Power_Popup {
  //   id: power_popup
  //   relatedWindow: root.relatedWindow
  //   parentControl: root

  //   powerSource: power_source
  // }

  Sprix_ShellPower {
    id: power_source
  }

  Sprix_IconRect {
    Layout.alignment: Qt.AlignHCenter
    padding: ShellTheme.padding
    implicitWidth: ShellTheme.icon_size_sidebar
    implicitHeight: ShellTheme.icon_size_sidebar
    make_mono: true
    source: power_source.profileIcon
    visible: root.visible
  }

  Sprix_IconRect {
    Layout.alignment: Qt.AlignHCenter
    padding: ShellTheme.padding
    implicitWidth: ShellTheme.icon_size_sidebar
    implicitHeight: ShellTheme.icon_size_sidebar
    make_mono: true
    source: power_source.batIcon
    visible: root.visible
  }

  Sprix_ShellLabel {
    Layout.alignment: Qt.AlignHCenter
    text: power_source.percent
    visible: root.visible
  }

}