import QtQuick
import QtQuick.Layouts

GridLayout {
    id: root

    property int padding: ShellTheme.padding
    property bool reverse: false
    required property int orientation
    readonly property bool horizontal: (root.orientation === Sprix.Orientation.Horizontal)

    layoutDirection: reverse ? Qt.RightToLeft : Qt.LeftToRight
    flow: horizontal ? GridLayout.LeftToRight : GridLayout.TopToBottom
    
    columns:  horizontal ? Sprix.max_int : 1
    rows:    !horizontal ? Sprix.max_int : 1

    columnSpacing:  horizontal ? padding : 0
    rowSpacing:    !horizontal ? padding : 0

}