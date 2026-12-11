import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "../themes"

Rectangle {
    id: root
    color: Theme.viewportBackground

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 32
            color: Theme.panelBackground

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: Theme.padding
                anchors.rightMargin: Theme.padding
                spacing: Theme.spacing * 2

                ButtonGroup { id: viewModeGroup }

                Button {
                    text: "2D"
                    checkable: true
                    checked: true
                    Layout.preferredWidth: 48
                    ButtonGroup.group: viewModeGroup
                }
                Button {
                    text: "3D"
                    checkable: true
                    Layout.preferredWidth: 48
                    ButtonGroup.group: viewModeGroup
                }

                ToolSeparator { Layout.fillHeight: true }

                CheckBox { text: qsTr("Сетка"); checked: true; font.pixelSize: Theme.fontSizeSmall }
                CheckBox { text: qsTr("Размеры");  checked: true; font.pixelSize: Theme.fontSizeSmall }

                Item { Layout.fillWidth: true }

                Label {
                    text: qsTr("Масштаб: 100%")
                    color: Theme.textMuted
                    font.pixelSize: Theme.fontSizeSmall
                }
            }
        }

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            Canvas {
                id: canvas
                anchors.fill: parent

                onWidthChanged:  requestPaint()
                onHeightChanged: requestPaint()

                Component.onCompleted: requestPaint()

                onPaint: {
                    const ctx = getContext("2d");
                    ctx.reset();

                    ctx.strokeStyle = "#25272b";
                    ctx.lineWidth = 1;
                    const step = 40;
                    for (let x = 0; x < width; x += step) {
                        ctx.beginPath(); ctx.moveTo(x + 0.5, 0); ctx.lineTo(x + 0.5, height); ctx.stroke();
                    }
                    for (let y = 0; y < height; y += step) {
                        ctx.beginPath(); ctx.moveTo(0, y + 0.5); ctx.lineTo(width, y + 0.5); ctx.stroke();
                    }

                    const cx = width / 2;
                    const cy = height / 2;
                    const scale = Math.min(width, height) / 550;

                    ctx.fillStyle = "rgba(53, 116, 240, 0.10)";
                    ctx.strokeStyle = Theme.accent;
                    ctx.lineWidth = 2;
                    ctx.beginPath();
                    ctx.rect(cx - 110 * scale, cy - 220 * scale, 220 * scale, 440 * scale);
                    ctx.fill();
                    ctx.stroke();

                    ctx.strokeStyle = Theme.accentHover;
                    ctx.lineWidth = 2;

                    function drawDisk(yPos, innerRadius) {
                        ctx.beginPath();
                        ctx.moveTo(cx - 110 * scale, yPos);
                        ctx.lineTo(cx - innerRadius * scale, yPos);
                        ctx.moveTo(cx + innerRadius * scale, yPos);
                        ctx.lineTo(cx + 110 * scale, yPos);
                        ctx.stroke();
                    }

                    drawDisk(cy - 160 * scale, 50);
                    drawDisk(cy - 40  * scale, 35);
                    drawDisk(cy + 80  * scale, 60);

                    ctx.strokeStyle = Theme.error;
                    ctx.setLineDash([6, 4]);
                    ctx.beginPath();
                    ctx.moveTo(cx, cy - 240 * scale);
                    ctx.lineTo(cx, cy + 240 * scale);
                    ctx.stroke();
                    ctx.setLineDash([]);

                    ctx.fillStyle = Theme.textMuted;
                    ctx.font = "12px sans-serif";
                    ctx.fillText(qsTr("Продольное сечение камеры"), 12, 20);
                }
            }

            Rectangle {
                anchors.centerIn: parent
                visible: !viewModeGroup.checkedButton ? false
                    : viewModeGroup.checkedButton.text === "3D"
                width: 320; height: 120
                color: "transparent"
                border.color: Theme.border
                border.width: 1

                Text {
                    anchors.centerIn: parent
                    text: qsTr("3D-режим будет реализован на этапе 8\n(Qt Quick 3D)")
                    color: Theme.textMuted
                    horizontalAlignment: Text.AlignHCenter
                    font.pixelSize: Theme.fontSizeNormal
                }
            }
        }
    }
}