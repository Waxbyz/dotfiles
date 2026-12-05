import QtQuick
import Quickshell
import Quickshell.Wayland

import "../../config"
import "../../animations"

Rectangle {
    id: root

    // behavior
    property string icon: "\uf011"
    property bool menuOpen: false
    property var entries: [
        { label: "poweroff", command: ["systemctl", "poweroff"] },
        { label: "reboot", command: ["systemctl", "reboot"] },
        { label: "logout", command: ["niri", "msg", "action", "quit", "--skip-confirmation"] }
    ]

    // style
    property int iconSize: 14
    property int hPadding: 8
    property color idleBg: Qt.alpha(Theme.dim, 0)
    property color hoverBg: Theme.dim
    property color idleFg: Theme.fg
    property color hoverFg: Theme.danger

    implicitWidth: glyph.implicitWidth + hPadding * 2
    implicitHeight: Config.barHeight - (Config.barBorderWidth + Config.itemInset) * 2
    radius: Theme.radius
    color: (area.containsMouse || menuOpen) ? hoverBg : idleBg

    // animations
    Behavior on color { ColorAnim {} }

    Text {
        id: glyph
        anchors.centerIn: parent
        text: root.icon
        color: (area.containsMouse || root.menuOpen) ? root.hoverFg : root.idleFg
        font { family: Theme.fontFamily; pixelSize: root.iconSize }

        Behavior on color { ColorAnim {} }
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.menuOpen = !root.menuOpen
    }

    // popup
    PopupWindow {
        visible: root.menuOpen || body.opacity > 0
        color: "transparent"
        implicitWidth: 130
        implicitHeight: list.implicitHeight + 8

        anchor {
            item: root
            edges: Edges.Bottom | Edges.Right
            gravity: Edges.Bottom | Edges.Left
        }

        BackgroundEffect.blurRegion: Region {
            item: body
            radius: Config.barRadius
        }

        Rectangle {
            id: body

            width: parent.width
            height: parent.height

            y: root.menuOpen ? 0 : -height
            opacity: root.menuOpen ? 1 : 0

            Behavior on y { NumAnim { duration: Anim.normal; easing.type: Anim.smooth } }
            Behavior on opacity { NumAnim { duration: Anim.normal } }

            color: Theme.bg
            radius: Config.barRadius
            border { width: Config.barBorderWidth; color: Config.barBorder }

            Column {
                id: list
                anchors { fill: parent; margins: 4 }
                spacing: 2

                Repeater {
                    model: root.entries

                    Rectangle {
                        id: entry
                        required property var modelData

                        width: list.width
                        height: 24
                        radius: Theme.radius
                        color: entryArea.containsMouse ? Theme.dim : Qt.alpha(Theme.dim, 0)

                        Behavior on color { ColorAnim {} }

                        Text {
                            anchors { left: parent.left; leftMargin: 8; verticalCenter: parent.verticalCenter }
                            text: entry.modelData.label
                            color: entryArea.containsMouse ? Theme.danger : Theme.fg
                            font { family: Theme.fontFamily; pixelSize: Theme.fontSize }

                            Behavior on color { ColorAnim {} }
                        }

                        MouseArea {
                            id: entryArea
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: {
                                root.menuOpen = false
                                Quickshell.execDetached(entry.modelData.command)
                            }
                        }
                    }
                }
            }
        }
    }
}