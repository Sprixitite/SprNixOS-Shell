pragma Singleton

import Quickshell

import QtQuick

Singleton {

    enum Orientation {
        Horizontal,
        Vertical
    }

    enum Side {
        Left,
        Right,
        Top,
        Bottom
    }

    enum TrilayoutOrient {
        Horizontal,
        Vertical
    }

    enum TrilayoutPos {
        Start,
        Middle,
        End
    }

    enum LabelType {
        Std,
        H1,
        H2,
        H3,
        H4
    }
    
    IntValidator {
        id: int_info
    }

    readonly property int max_int: int_info.top
    readonly property int min_int: int_info.bottom

    function side_to_edge(side: int): int {
        switch (side) {
            case Sprix.Side.Left:
                return Edges.Left
            case Sprix.Side.Right:
                return Edges.Right
            case Sprix.Side.Top:
                return Edges.Top
            case Sprix.Side.Bottom:
                return Edges.Bottom
        }
        console.log("ERROR: side wasn't valid")
    }

    function side_to_opposite_edge(side: int): int { return side_to_edge(side_to_opposite(side)) }

    function side_to_opposite(side: int): int {
        switch (side) {
            case Sprix.Side.Left:
                return Sprix.Side.Right
            case Sprix.Side.Right:
                return Sprix.Side.Left
            case Sprix.Side.Top:
                return Sprix.Side.Bottom
            case Sprix.Side.Bottom:
                return Sprix.Side.Top
        }
        console.log("ERROR: side wasn't valid")
    }

    function side_to_orientation(side: int): int {
        switch (side) {
            case Sprix.Side.Left:
            case Sprix.Side.Right:
                return Sprix.Orientation.Vertical;
            case Sprix.Side.Top:
            case Sprix.Side.Bottom:
                return Sprix.Orientation.Horizontal;
        }
        console.log("ERROR: side wasn't valid");
    }

    function perpendicular_orientation(orientation: int): int {
        switch (orientation) {
            case Sprix.Orientation.Horizontal:
                return Sprix.Orientation.Vertical;
            case Sprix.Orientation.Vertical:
                return Sprix.Orientation.Horizontal;
        }
        console.log("ERROR: orientation wasn't valid")
    }

}