import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland

import "../config"

PanelWindow {
    id: root

    WlrLayershell.namespace: "quickshell:bar"

    anchors {
        top: true
    }

    margins {
        top: Config.barMarginTop
    }

    implicitWidth: pill.implicitWidth
    implicitHeight: Config.barHeight
    color: "transparent"

    Rectangle {
        id: pill

        anchors.fill: parent
        implicitWidth: Math.max(
            Config.barMinWidth,
            content.implicitWidth + Config.barPaddingH * 2
        )

        radius: Config.barRadius
        color: Config.barBackground
        border.color: Config.barBorder
        border.width: Config.barBorderWidth
        antialiasing: true

        RowLayout {
            id: content

            anchors.fill: parent
            anchors.leftMargin: Config.barPaddingH
            anchors.rightMargin: Config.barPaddingH
            spacing: Config.itemInset * 2

        }
    }
}