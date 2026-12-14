import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import VacuumDesorption

Rectangle {
    id: root
    color: Theme.viewportBackground
    border.color: Theme.border

    // topLeftRadius: Theme.panelRadius
    // topRightRadius: Theme.panelRadius
    radius: Theme.panelRadius

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 35
            color: Theme.panelHeaderBackground
            border.color: Theme.border

            topLeftRadius: Theme.panelRadius
            topRightRadius: Theme.panelRadius

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 8
                anchors.rightMargin: 8
                spacing: 5

                ButtonGroup { id: viewModeGroup }
                ToolButton {
                    text: "2D"
                    checkable: true
                    checked: true
                    ButtonGroup.group: viewModeGroup
                }
                ToolButton {
                    text: "3D"
                    checkable: true
                    ButtonGroup.group: viewModeGroup
                }
                Rectangle { width: 1; height: 20; color: Theme.border }
                ToolButton { text: "\uE71E"; font.family: "Segoe MDL2 Assets"; ToolTip.text: qsTr("Увеличить") }
                ToolButton { text: "\uE71F"; font.family: "Segoe MDL2 Assets"; ToolTip.text: qsTr("Уменьшить") }
                ToolButton { text: "\uE9A6"; font.family: "Segoe MDL2 Assets"; ToolTip.text: qsTr("Вписать модель") }
                ToolButton { text: "\uE80A"; font.family: "Segoe MDL2 Assets"; checkable: true; checked: true; ToolTip.text: qsTr("Сетка") }
                Item { Layout.fillWidth: true }
            }
        }

        Canvas {
            id: canvas
            Layout.fillWidth: true
            Layout.fillHeight: true
            antialiasing: true

            onPaint: {
                const ctx = getContext("2d");
                ctx.reset();

                // Background grid
                ctx.strokeStyle = "#e9edf3";
                ctx.lineWidth = 1;
                for (let x = 0; x < width; x += 32) {
                    ctx.beginPath(); ctx.moveTo(x, 0); ctx.lineTo(x, height); ctx.stroke();
                }
                for (let y = 0; y < height; y += 32) {
                    ctx.beginPath(); ctx.moveTo(0, y); ctx.lineTo(width, y); ctx.stroke();
                }

                const cx = width / 2;
                const cy = height / 2;

                // Main axis
                ctx.setLineDash([6, 5]);
                ctx.strokeStyle = "#aeb9c8";
                ctx.beginPath(); ctx.moveTo(24, cy); ctx.lineTo(width - 24, cy); ctx.stroke();
                ctx.setLineDash([]);

                // Simplified chamber cross-section
                const chamberW = Math.min(width * 0.68, 560);
                const chamberH = Math.min(height * 0.43, 210);
                const x = cx - chamberW / 2;
                const y = cy - chamberH / 2;

                ctx.fillStyle = "#dce3eb";
                ctx.strokeStyle = "#596879";
                ctx.lineWidth = 3;
                ctx.fillRect(x, y, chamberW, chamberH);
                ctx.strokeRect(x, y, chamberW, chamberH);

                // Internal tube
                ctx.fillStyle = "#f8fafc";
                ctx.strokeStyle = "#738195";
                ctx.lineWidth = 2;
                ctx.fillRect(x + 24, cy - chamberH * 0.19, chamberW - 48, chamberH * 0.38);
                ctx.strokeRect(x + 24, cy - chamberH * 0.19, chamberW - 48, chamberH * 0.38);

                // Disks / baffles
                const diskPositions = [0.18, 0.40, 0.62, 0.82];
                ctx.fillStyle = "#9eacbd";
                ctx.strokeStyle = "#526174";
                diskPositions.forEach(function (p) {
                    const dx = x + chamberW * p;
                    ctx.fillRect(dx - 6, y + 16, 12, chamberH - 32);
                    ctx.strokeRect(dx - 6, y + 16, 12, chamberH - 32);
                });

                // Coordinate triad
                ctx.lineWidth = 2;
                ctx.strokeStyle = "#d64b45";
                ctx.beginPath(); ctx.moveTo(35, height - 34); ctx.lineTo(75, height - 34); ctx.stroke();
                ctx.strokeStyle = "#26945c";
                ctx.beginPath(); ctx.moveTo(35, height - 34); ctx.lineTo(35, height - 74); ctx.stroke();
                ctx.fillStyle = "#d64b45"; ctx.font = "12px sans-serif"; ctx.fillText("X", 80, height - 30);
                ctx.fillStyle = "#26945c"; ctx.fillText("Z", 29, height - 80);
            }
        }
    }
}
