import Quickshell
import Quickshell.Widgets

import QtQuick

Rectangle {

    default property Item item

    implicitHeight: wrapper.implicitHeight
    implicitWidth:  wrapper.implicitWidth

    WrapperItem {
        id: wrapper

        height: parent.height
        width: parent.width

        child: item
    }

    // data: [item]

}