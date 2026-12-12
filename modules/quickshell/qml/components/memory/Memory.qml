import QtQuick
import Quickshell.Io

import "../../config"

Row {
    id: root

    property real usagePercent: 0

    spacing: 0

    FileView {
        id: meminfo
        path: "/proc/meminfo"
        onLoaded: {
            const content = text()
            const totalMatch = content.match(/MemTotal:\s+(\d+)/)
            const availMatch = content.match(/MemAvailable:\s+(\d+)/)
            if (totalMatch && availMatch) {
                const total = parseInt(totalMatch[1], 10)
                const avail = parseInt(availMatch[1], 10)
                if (total > 0) {
                    root.usagePercent = ((total - avail) / total) * 100
                }
            }
        }
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: meminfo.reload()
    }

    Text {
        text: "Mem: "
        color: Theme.fg
        font { family: Theme.fontFamily; pixelSize: Theme.fontSize }
    }

    Text {
        text: root.usagePercent.toFixed(1) + "%"
        color: Theme.fgBright
        font { family: Theme.fontFamily; pixelSize: Theme.fontSize }
    }
}