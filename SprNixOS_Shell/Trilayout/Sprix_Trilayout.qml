import QtQuick
import QtQuick.Layouts

import ".."

Sprix_RowOrColumn {
    id: root

    // alignContent: FlexboxLayout.AlignSpaceEvenly
    // alignItems: FlexboxLayout.AlignCenter
    // justifyContent: FlexboxLayout.JustifySpaceBetween
    
    uniformCellWidths:  isHorizontal
    uniformCellHeights: isVertical

    rows:    isHorizontal ? 1 : 3
    columns: isVertical   ? 1 : 3

    readonly property bool isHorizontal: root.orientation === Sprix.Orientation.Horizontal
    readonly property bool isVertical:   !isHorizontal

    default property list<Item> items: []

    Sprix_RowOrColumn {
        id: start

        Layout.fillWidth:  isHorizontal
        Layout.fillHeight: isVertical
        Layout.alignment:  isHorizontal ? (Qt.AlignLeft | Qt.AlignVCenter) : (Qt.AlignTop | Qt.AlignHCenter)
        
        // anchors.fill:   parent
        orientation:    root.orientation
        // direction:      root.direction
        // gap:            root.gap
        // justifyContent: FlexboxLayout.JustifyStart
        // alignItems:     FlexboxLayout.AlignCenter
    }

    Sprix_RowOrColumn {
        id: middle

        Layout.fillWidth:  isHorizontal
        Layout.fillHeight: isVertical
        Layout.alignment:  Qt.AlignCenter

        // anchors.fill:   parent
        orientation:    root.orientation
        // direction:      root.direction
        // gap:            root.gap
        // justifyContent: FlexboxLayout.JustifyCenter
        // alignItems:     FlexboxLayout.AlignCenter
    }

    Sprix_RowOrColumn {
        id: end

        reverse: true

        Layout.fillWidth:  isHorizontal
        Layout.fillHeight: isVertical
        Layout.alignment:  isHorizontal ? (Qt.AlignRight | Qt.AlignVCenter) : (Qt.AlignBottom | Qt.AlignHCenter)

        // anchors.fill:   parent
        orientation:    root.orientation
        // direction:      root.direction
        // gap:            root.gap
        // justifyContent: FlexboxLayout.JustifyEnd
        // alignItems:     FlexboxLayout.AlignCenter
    }
    
    onItemsChanged: {
        var startList = []
        var midList   = []
        var endList   = []

        for (const item of root.items) {
            if (item.enabled === false) {
                continue
            }
            if (item.layout_pos === 0) {
                startList.push(item)
            } else if (item.layout_pos === 1) {
                midList.push(item)
            } else if (item.layout_pos === 2) {
                endList.push(item)
            } else {
                console.log("got invalid trilayout pos")
            }
        }

        startList.sort((a,b) => a.layout_subpos - b.layout_subpos)
        midList.sort((a,b) => a.layout_subpos - b.layout_subpos)
        endList.sort((a,b) => a.layout_subpos - b.layout_subpos)

        start.children = startList
        middle.children = midList
        end.children = endList
    }
}