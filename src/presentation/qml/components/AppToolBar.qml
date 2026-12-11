import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "../themes"

ToolBar {
    id: root
    implicitHeight: Theme.toolbarHeight

    background: Rectangle {
        color: Theme.panelBackground

        Rectangle {
            anchors { left: parent.left; right: parent.right; bottom: parent.bottom }
            height: 1
            color: Theme.border
        }
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: Theme.padding
        anchors.rightMargin: Theme.padding
        spacing: Theme.spacing

        Repeater {
            model: [
                { label: qsTr("+ Диск"),    tip: qsTr("Создать диск") },
                { label: qsTr("+ Цилиндр"), tip: qsTr("Создать цилиндр") },
                { sep: true },
                { label: qsTr("Удалить"),   tip: qsTr("Удалить выбранный объект (Del)") },
                { sep: true },
                { label: qsTr("Отменить"),  tip: qsTr("Отменить последнее действие (Ctrl+Z)") },
                { label: qsTr("Повторить"), tip: qsTr("Повторить действие (Ctrl+Y)") },
                { sep: true },
                { label: qsTr("Проверить"), tip: qsTr("Проверить корректность геометрии") },
                { sep: true },
                { label: qsTr("Сохранить"), tip: qsTr("Сохранить модель (Ctrl+S)") }
            ]

            delegate: Loader {
                sourceComponent: modelData.sep ? separatorComponent : buttonComponent

                Component {
                    id: separatorComponent
                    ToolSeparator { Layout.fillHeight: true }
                }

                Component {
                    id: buttonComponent
                    ToolButton {
                        text: modelData.label
                        ToolTip.visible: hovered
                        ToolTip.text: modelData.tip
                        ToolTip.delay: 400
                        font.pixelSize: Theme.fontSizeNormal
                    }
                }
            }
        }

        Item { Layout.fillWidth: true }
    }
}