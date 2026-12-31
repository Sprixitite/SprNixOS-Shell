pragma Singleton

import Quickshell
import QtQuick

Singleton {
  id: root
  
  property real font_size_std: 12
  property real font_size_h4:  14
  property real font_size_h3:  16
  property real font_size_h2:  20
  property real font_size_h1:  28
  property string font_family: "DINish"
  property string font_style: "SemiBold"
  property bool font_all_bold: false
  
  property color text_col: Qt.rgba(1,1,1,1)
  property bool  text_outline: false
  property color text_outline_col: Qt.rgba(0,0,0,1)
  
  property color sep_col: Qt.rgba(1,1,1,1)
  
  property real shell_opacity: 0.5

  property int sidebar_side: Sprix.Side.Right
  property int sidebar_width: 32

  property bool music_notif_enabled: false

  property int padding: 8
  property int padding_2x:  this.padding * 2
  property int padding_3x:  this.padding * 3
  property int padding_4x:  this.padding * 4
  property int padding_8x:  this.padding * 8
  property int padding_16x: this.padding * 16

  property int icon_size_sidebar:  24
  property int icon_size_smallest: 16
  property int icon_size_small:    24
  property int icon_size_medium:   32
  property int icon_size_large:    64

  // Animation speeds (ms)
  property real responsive_fast: 100
  property real responsive_medium: 250
  property real responsive_slow: 500

  property int popup_distance: 16

  // Grey colours stolen from gnome
  property color panel_darkest: "#36363a"
  property color panel_medium:  "#48484b"

  property color panel_divider: "#68686b"
  property color panel_border:  "#424247"
  
}
