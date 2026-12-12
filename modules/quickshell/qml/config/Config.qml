pragma Singleton

import QtQuick
import Quickshell

Singleton {
    //spacing
    readonly property int itemInset: 3

    //bar layout and geometry
    readonly property int barHeight: 36
    readonly property int barMinWidth: 320
    readonly property int barMarginTop: 8
    readonly property int barPaddingH: 14
    readonly property int barBorderWidth: 1
    readonly property int barRadius: barHeight / 2
    readonly property real barOpacity: 0.72

    //bar colors
    readonly property color barBackground: Qt.alpha(Theme.bg, barOpacity)
    readonly property color barBorder: Qt.alpha(Theme.accent, 0.25)
}