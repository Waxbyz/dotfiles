pragma Singleton

import QtQuick
import Quickshell

Singleton {
    // bar
    readonly property string barPosition: "top"   // "top" | "bottom"
    readonly property int barHeight: 28
    readonly property int barRadius: 6
    readonly property int barMarginTop: 6
    readonly property int barMarginSide: 8
    readonly property int barPadding: 8
    readonly property int barSpacing: 8
    readonly property int barBorderWidth: 1

    readonly property int itemInset: 3

    readonly property real barOpacity: 0.7
    readonly property color barBackground: Qt.alpha(Theme.bg, barOpacity)
    readonly property color barBorder: Theme.dim
}