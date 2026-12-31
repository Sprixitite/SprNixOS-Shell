import Quickshell

import QtQuick
import QtQuick.Layouts

import "../"

Sprix_RowOrColumn {
  id: root

  property int sep_width: 2

  padding: sep_width

  implicitHeight: (orientation === Sprix.Orientation.Vertical) ? (sep_width * 3) : sep_width
  implicitWidth:  (orientation === Sprix.Orientation.Vertical) ? sep_width : (sep_width * 3)

  Rectangle {
    implicitWidth:  sep_width
    implicitHeight: sep_width
    color: ShellTheme.sep_col
  }

  Rectangle {
    implicitWidth:  sep_width
    implicitHeight: sep_width
    color: ShellTheme.sep_col
  }
}