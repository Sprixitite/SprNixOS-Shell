import QtQuick

QtObject {
    id: root
    property list<QtObject> children
    default property alias data: root.children
}