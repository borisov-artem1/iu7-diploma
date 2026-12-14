import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import VacuumDesorption

Rectangle {
    id: root
    color: Theme.panelBackground
    radius: Theme.panelRadius
    border.color: Theme.border
    border.width: 1
    clip: true

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // The tab strip and the content area share one white surface.
        // The selected tab is light blue and visually joins the information area.
        TabBar {
            id: tabs
            Layout.fillWidth: true
            Layout.preferredHeight: 38
            spacing: 4
            padding: 6
            background: Rectangle {
                color: Theme.panelBackground

                topLeftRadius: Theme.panelRadius
                topRightRadius: Theme.panelRadius
            }

            Repeater {
                model: [qsTr("Журнал"), qsTr("Ошибки"), qsTr("Расчёт")]
                delegate: TabButton {
                    required property int index
                    required property string modelData
                    text: modelData
                    implicitWidth: 104
                    implicitHeight: 30
                    padding: 8
                    font.pixelSize: Theme.fontSizeNormal
                    font.weight: tabs.currentIndex === index ? Font.DemiBold : Font.Normal

                    background: Rectangle {
                        radius: Theme.controlRadius
                        color: tabs.currentIndex === index
                               ? Theme.tabSelected
                               : (parent.hovered ? Theme.panelHover : Theme.panelBackground)
                        border.width: tabs.currentIndex === index ? 1 : 0
                        border.color: Theme.tabSelectedBorder
                    }
                    contentItem: Text {
                        text: parent.text
                        color: Theme.text
                        font: parent.font
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            height: 1
            color: Theme.border
        }

        StackLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            currentIndex: tabs.currentIndex

            ListView {
                clip: true
                boundsBehavior: Flickable.StopAtBounds
                model: ListModel {
                    ListElement { time: "14:32:15"; message: "Создан диск"; kind: "info" }
                    ListElement { time: "14:32:17"; message: "Создан цилиндр"; kind: "info" }
                    ListElement { time: "14:32:20"; message: "Геометрия успешно проверена"; kind: "success" }
                    ListElement { time: "14:35:08"; message: "Модель сохранена в файл: chamber.json"; kind: "info" }
                }
                delegate: RowLayout {
                    width: ListView.view.width - 24
                    x: 12
                    height: 25
                    spacing: 10
                    Text {
                        text: model.kind === "success" ? "\u2713" : "\u2139"
                        color: model.kind === "success" ? Theme.success : Theme.accent
                        font.pixelSize: 14
                    }
                    Text {
                        text: model.time
                        color: Theme.textMuted
                        font.family: "Consolas"
                        font.pixelSize: Theme.fontSizeSmall
                    }
                    Text {
                        Layout.fillWidth: true
                        text: model.message
                        color: Theme.text
                        font.pixelSize: Theme.fontSizeNormal
                        elide: Text.ElideRight
                    }
                }
            }

            Item {
                Label {
                    anchors.centerIn: parent
                    text: qsTr("Ошибок нет")
                    color: Theme.textMuted
                }
            }

            Item {
                Label {
                    anchors.centerIn: parent
                    text: qsTr("Расчёт ещё не запускался")
                    color: Theme.textMuted
                }
            }
        }
    }
}
