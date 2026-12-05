import QtQuick
import Quickshell
import Quickshell.Wayland

import "../config"

PanelWindow {
    id: root

    property alias leftItems: left.data
    property alias centerItems: center.data
    property alias rightItems: right.data

    anchors {
        top: Config.barPosition === "top"
        bottom: Config.barPosition === "bottom"
        left: true
        right: true
    }
    margins {
        top: Config.barPosition === "top" ? Config.barMarginTop : 0
        bottom: Config.barPosition === "bottom" ? Config.barMarginTop : 0
        left: Config.barMarginSide
        right: Config.barMarginSide
    }
    implicitHeight: Config.barHeight

    color: "transparent"

    BackgroundEffect.blurRegion: Region {
        item: body
        radius: Config.barRadius
    }

    Rectangle {
        id: body
        anchors.fill: parent
        color: Config.barBackground
        radius: Config.barRadius
        border { width: Config.barBorderWidth; color: Config.barBorder }

        Row {
            id: left
            spacing: Config.barSpacing
            anchors {
                left: parent.left
                leftMargin: Config.barPadding
                verticalCenter: parent.verticalCenter
            }
        }

        Row {
            id: center
            spacing: Config.barSpacing
            anchors.centerIn: parent
        }

        Row {
            id: right
            spacing: Config.barSpacing
            anchors {
                right: parent.right
                rightMargin: Config.barPadding
                verticalCenter: parent.verticalCenter
            }
        }
    }
}