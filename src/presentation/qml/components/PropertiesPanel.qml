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

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: Theme.panelHeaderHeight
            color: Theme.panelHeaderBackground
            border.color: Theme.border

            topLeftRadius: Theme.panelRadius
            topRightRadius: Theme.panelRadius
            Text {
                anchors.left: parent.left
                anchors.leftMargin: 10
                anchors.verticalCenter: parent.verticalCenter
                text: qsTr("Свойства объекта")
                color: Theme.text
                font.bold: true
                font.pixelSize: Theme.fontSizeNormal
            }
        }

        ScrollView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            contentWidth: availableWidth

            ColumnLayout {
                width: root.width - 24
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 13

                RowLayout {
                    Layout.topMargin: 14
                    Layout.fillWidth: true
                    
                    Image {
                        source: "qrc:/qt/qml/VacuumDesorption/src/presentation/resources/disk_with_hole.png"
                        Layout.preferredWidth: 120
                        Layout.preferredHeight: 80

                        fillMode: Image.PreserveAspectFit

                        smooth: true
                        mipmap: true
                        antialiasing: true

                        sourceSize: Qt.size(240, 160)
                    }
                    Label {
                        text: qsTr("Диск")
                        color: Theme.text
                        font.bold: true
                        font.pixelSize: 16
                    }
                }

                Rectangle { Layout.fillWidth: true; height: 1; color: Theme.border }

                component PropertyField: ColumnLayout {
                    property string caption: ""
                    property string value: ""
                    Layout.fillWidth: true
                    spacing: 4
                    Label {
                        text: parent.caption
                        color: Theme.textMuted
                        font.pixelSize: Theme.fontSizeSmall
                    }
                    TextField {
                        Layout.fillWidth: true
                        text: parent.value
                        selectByMouse: true
                        font.pixelSize: Theme.fontSizeNormal
                        color: Theme.text
                        background: Rectangle {
                            color: "#ffffff"
                            radius: 4
                            border.color: parent.activeFocus ? Theme.accent : Theme.border
                        }
                    }
                }

                PropertyField { caption: qsTr("Внешний радиус, мм"); value: "150.0" }
                PropertyField { caption: qsTr("Внутренний радиус, мм"); value: "50.0" }
                PropertyField { caption: qsTr("Положение по Z, мм"); value: "0.0" }

                Item { Layout.preferredHeight: 10 }

                RowLayout {
                    Layout.fillWidth: true
                    Layout.bottomMargin: 16
                    Button {
                        Layout.fillWidth: true
                        text: qsTr("Применить")
                        palette.button: Theme.accent
                        palette.buttonText: "white"
                    }
                    Button {
                        Layout.fillWidth: true
                        text: qsTr("Отмена")
                    }
                }
            }
        }
    }
}
