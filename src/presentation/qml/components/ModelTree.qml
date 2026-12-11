import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "../themes"

Rectangle {
    id: root
    color: Theme.panelBackground

    Rectangle {
        anchors { right: parent.right; top: parent.top; bottom: parent.bottom }
        width: 1
        color: Theme.border
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        Rectangle {
            Layout.fillWidth: true
            implicitHeight: Theme.panelHeaderHeight
            color: Theme.panelHeaderBackground

            Text {
                anchors { left: parent.left; leftMargin: Theme.padding
                    verticalCenter: parent.verticalCenter }
                text: qsTr("Структура модели")
                color: Theme.text
                font.bold: true
                font.pixelSize: Theme.fontSizeNormal
            }
        }

        ListView {
            id: treeView
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            boundsBehavior: Flickable.StopAtBounds

            model: ListModel {
                id: treeModel
                ListElement { label: "Вакуумная камера"; depth: 0; type: "root" }
                ListElement { label: "Диск 1";           depth: 1; type: "disk" }
                ListElement { label: "Цилиндр 1";        depth: 1; type: "cylinder" }
                ListElement { label: "Диск 2";           depth: 1; type: "disk" }
                ListElement { label: "Цилиндр 2";        depth: 1; type: "cylinder" }
                ListElement { label: "Диск 3";           depth: 1; type: "disk" }
            }

            delegate: ItemDelegate {
                id: row
                width: ListView.view.width
                implicitHeight: 26
                highlighted: ListView.view.currentIndex === index

                background: Rectangle {
                    color: row.highlighted ? Theme.accent
                        : row.hovered     ? Theme.panelHover
                            :                   "transparent"
                }

                contentItem: Row {
                    anchors { fill: parent; leftMargin: Theme.padding + model.depth * 16
                        rightMargin: Theme.padding }
                    spacing: 6

                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        width: 12
                        text: model.type === "root" ? "▾" : "•"
                        color: row.highlighted ? "#ffffff" : Theme.textMuted
                        font.pixelSize: Theme.fontSizeSmall
                    }

                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        text: model.label
                        color: row.highlighted ? "#ffffff" : Theme.text
                        font.pixelSize: Theme.fontSizeNormal
                        elide: Text.ElideRight
                        width: parent.width - 24
                    }
                }

                onClicked: ListView.view.currentIndex = index

                TapHandler {
                    acceptedButtons: Qt.RightButton
                    onTapped: {
                        ListView.view.currentIndex = index
                        contextMenu.popup()
                    }
                }

                Menu {
                    id: contextMenu
                    MenuItem { text: qsTr("Редактировать") }
                    MenuItem { text: qsTr("Удалить") }
                    MenuSeparator {}
                    MenuItem { text: qsTr("Переместить вверх") }
                    MenuItem { text: qsTr("Переместить вниз") }
                    MenuItem { text: qsTr("Дублировать") }
                    MenuSeparator {}
                    MenuItem { text: qsTr("Информация") }
                }
            }
        }
    }
}