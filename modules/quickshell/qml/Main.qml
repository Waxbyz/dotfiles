import QtQuick
import Quickshell

import "config"
import "windows"
import "components/power"
import "components/memory"

Scope {
    Variants {
        model: Quickshell.screens

        Bar {
            required property var modelData
            screen: modelData

            rightItems: [
                Memory {},
                Text {
                    text: "|"
                    color: Theme.fg
                    font { family: Theme.fontFamily; pixelSize: Theme.fontSize }
                },
                Power {}
            ]
        }
    }
}