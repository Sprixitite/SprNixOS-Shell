import Quickshell
import Quickshell.Io
import Quickshell.Wayland

import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import QtQuick.Layouts

import ".."
import "../Trilayout"
import "./Clock"
import "./Power"
import "./SysCtrl"
import "./SysTray"
import "./WspcInfo"

PanelWindow {
  id: root

  required property var sprixPolkit
  
  property int side: ShellTheme.sidebar_side
  property bool blurEnabled: true


  readonly property bool horizontal: root.side === Sprix.Side.Top || root.side === Sprix.Side.Bottom;

  onBlurEnabledChanged: {
    if (blurEnabled) {
      hide_blur.stop()
      show_blur.start()
    } else {
      show_blur.stop()
      hide_blur.start()
    }
  }
  
  color: "transparent"
  surfaceFormat.opaque: false
  BackgroundEffect.blurRegion: {
    if (root.blurEnabled) {
      return blur_region
    } else {
      return null
    }
  }

  Region {
    id: blur_region

    item: blur_rect

    topLeftRadius:  blur_rect.topLeftRadius
    topRightRadius: blur_rect.topRightRadius
  }

  anchors {
    top:    root.side !== Sprix.Side.Bottom
    bottom: root.side !== Sprix.Side.Top
    left:   root.side !== Sprix.Side.Right
    right:  root.side !== Sprix.Side.Left
  }
  
  implicitHeight:  root.horizontal ? ShellTheme.sidebar_width : 0
  implicitWidth:  !root.horizontal ? ShellTheme.sidebar_width : 0
  
  Rectangle {
    id: content_rect

    anchors.fill: parent
    color: "transparent"

    Rectangle {
      id: blur_rect

      anchors.top:    parent.top
      anchors.bottom: parent.bottom

      width:  parent.width
      height: parent.height

      color: "#66000000"

      SequentialAnimation {
        id: show_blur
        PropertyAction {
            target: blur_rect
            property: "visible"
            value: true
        }
        NumberAnimation {
            target: blur_rect
            property: "x"
            to: 0
            duration: ShellTheme.responsive_medium
            easing.type: Easing.OutCubic
        }
      }

      SequentialAnimation {
          id: hide_blur
          NumberAnimation {
              target: blur_rect
              property: "x"
              to: blur_rect.width
              duration: ShellTheme.responsive_medium
              easing.type: Easing.InCubic
          }
          PropertyAction {
              target: blur_rect
              property: "visible"
              value: false
          }
      }
    }
    
    Sprix_Trilayout {
      anchors.fill: parent
      orientation: Sprix.side_to_orientation(root.side)

      Sprix_Trilayout_Item {
        layout_pos: Sprix.TrilayoutPos.Start
        layout_subpos: 0

        Sprix_Sidebar_Sysctrl {
          side: root.side

          polkitAgent: root.sprixPolkit
        }
      }

      Sprix_Trilayout_Item {
        enabled: sidebar_power.visible
        layout_pos: Sprix.TrilayoutPos.Start
        layout_subpos: 1

        Sprix_Sidebar_Power {
          id: sidebar_power
          side: root.side
        }
      }

      Sprix_Trilayout_Item {
        layout_pos: Sprix.TrilayoutPos.Start
        layout_subpos: 2

        Sprix_Sidebar_WspcInfo {
          side: root.side
        }
      }

      Sprix_Trilayout_Item {
        layout_pos: Sprix.TrilayoutPos.Middle
        layout_subpos: 0

        Sprix_Sidebar_Clock {
          side: root.side
        }
      }

      Sprix_Trilayout_Item {
        layout_pos: Sprix.TrilayoutPos.End
        layout_subpos: 0

        Sprix_Sidebar_SysTray {
          orientation: root.horizontal ? Sprix.Orientation.Horizontal : Sprix.Orientation.Vertical
          item_size_main:  ShellTheme.icon_size_sidebar
        }
      }

    }
  }

  IpcHandler {
    id: ipc
    target: {
      // I would prefer that this ID be as specific as possible
      // Unfortunately, hyprland's width/height are physical pixels
      // Whereas Quickshell's width/height are logical pixels
      // Causing the ID to mismatch with scaled monitors
      var screen = root.screen
      var pos  = screen.x + "x" + screen.y

      var size = screen.width + "x" + screen.height
      return "sidebar_" + screen.name + "_" + pos + "_" + size
    }

    function setBg(to: bool) {
      root.blurEnabled = to
    }
  }

}
