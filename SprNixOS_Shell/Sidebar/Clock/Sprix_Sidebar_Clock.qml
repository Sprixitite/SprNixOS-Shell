import Quickshell
import QtQuick
import QtQuick.Layouts

import ".."
import "../.."
import "../../Separators"

Sprix_SidebarBtn {
  id: root

  panel: Sprix_Sidebar_Clock_Popup {
    id: clock_popup
    // owner: root
    parentControl: root
    time_source:   clock_data
  }

  item_gaps: ShellTheme.padding / 2

  readonly property int sep_orient: Sprix.perpendicular_orientation(root.orientation)

  SystemClock { id: clock_data; precision: SystemClock.Seconds }

  // Sprix_ShellLabel {
  //   Layout.alignment: Qt.AlignHCenter
  //   text: Qt.formatDate(clock_data.date, "ddd")
  // }
    
  // Sprix_HSep {
  //   Layout.alignment: Qt.AlignHCenter
  //   Layout.fillWidth: true
  //   Layout.leftMargin:  ShellTheme.padding
  //   Layout.rightMargin: ShellTheme.padding
  // }
    
  Sprix_ShellLabel {
    Layout.alignment: Qt.AlignCenter
    text: Qt.formatTime(clock_data.date, "hh")
    labelType: Sprix.LabelType.H3
  }

  Sprix_Sep_Colon {
    orientation: sep_orient
    Layout.alignment: Qt.AlignCenter
  }
  
  Sprix_ShellLabel {
    Layout.alignment: Qt.AlignCenter
    text: Qt.formatTime(clock_data.date, "mm")
    labelType: Sprix.LabelType.H3
  }

  Sprix_Sep_Colon {
    orientation: sep_orient
    Layout.alignment: Qt.AlignCenter
  }
  
  Sprix_ShellLabel {
    Layout.alignment: Qt.AlignCenter
    text: Qt.formatTime(clock_data.date, "ss")
    labelType: Sprix.LabelType.H3
  }

}