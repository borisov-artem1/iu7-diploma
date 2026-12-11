import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "../themes"

Rectangle {
    id: root
    color: Theme.panelBackground

    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top }
        height: 1
        color: Theme.border
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        TabBar {
            id: tabs
            Layout.fillWidth: true

            TabButton { text: qsTr("Журнал") }
            TabButton { text: qsTr("Ошибки") }
            TabButton { text: qsTr("Расчёт") }
        }

        StackLayout {
            currentIndex: tabs.currentIndex
            Layout.fillWidth: true
            Layout.fillHeight: true

            // --- Журнал ---
            ListView {
                clip: true
                boundsBehavior: Flickable.StopAtBounds

                model: ListModel {
                    ListElement { time: "15:32:10"; message: "Создан диск 1";                     type: "info" }
                    ListElement { time: "15:32:15"; message: "Создан цилиндр 1";                  type: "info" }
                    ListElement { time: "15:32:20"; message: "Геометрия успешно проверена";       type: "success" }
                    ListElement { time: "15:32:30"; message: "Модель сохранена";                  type: "info" }
                }

                delegate: Text {
                    width: ListView.view.width
                    leftPadding: Theme.padding
                    rightPadding: Theme.padding
                    topPadding: 2
                    bottomPadding: 2
                    text: "[" + model.time + "]  " + model.message
                    color: model.type === "success" ? Theme.success
                        : model.type === "error"   ? Theme.error
                            :                            Theme.text
                    font.family: Theme.monoFont
                    font.pixelSize: Theme.fontSizeSmall
                }
            }

            Item {
                Text {
                    anchors.centerIn: parent
                    text: qsTr("Ошибок не обнаружено")
                    color: Theme.textMuted
                    font.italic: true
                    font.pixelSize: Theme.fontSizeNormal
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.margins: Theme.padding
                spacing: Theme.spacing

                Label {
                    text: qsTr("Расчёт не запущен")
                    color: Theme.textMuted
                    font.italic: true
                    font.pixelSize: Theme.fontSizeNormal
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: Theme.spacing

                    ProgressBar {
                        Layout.fillWidth: true
                        value: 0.0
                    }
                    Label {
                        text: "0%"
                        color: Theme.text
                        font.pixelSize: Theme.fontSizeSmall
                    }
                }

                Label {
                    text: qsTr("Итерация: — / —    Молекул: — / —")
                    color: Theme.textMuted
                    font.family: Theme.monoFont
                    font.pixelSize: Theme.fontSizeSmall
                }

                Item { Layout.fillHeight: true }

                Button {
                    text: qsTr("Отменить расчёт")
                    enabled: false
                }
            }
        }
    }
}