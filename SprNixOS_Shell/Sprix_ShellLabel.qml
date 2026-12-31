import Quickshell
import QtQuick

Text {
  id: root

  property int labelType: Sprix.LabelType.Std

  font.family: ShellTheme.font_family
  font.pointSize: {
    switch (root.labelType) {
      case Sprix.LabelType.H4:
        return ShellTheme.font_size_h4
      case Sprix.LabelType.H3:
        return ShellTheme.font_size_h3
      case Sprix.LabelType.H2:
        return ShellTheme.font_size_h2
      case Sprix.LabelType.H1:
        return ShellTheme.font_size_h1
    }
    return ShellTheme.font_size_std
  }
  font.bold: ShellTheme.font_all_bold
  font.styleName: ShellTheme.font_style
  
  color: ShellTheme.text_col
  
  style: ShellTheme.text_outline ? Text.Outline : Text.Normal
  styleColor: ShellTheme.text_outline_col
}
