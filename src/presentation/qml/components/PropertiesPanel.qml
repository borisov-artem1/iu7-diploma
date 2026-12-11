import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "../themes"

Rectangle {
    id: root
    color: Theme.panelBackground

    Rectangle {
        anchors { left: parent.left; top: parent.top; bottom: parent.bottom }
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
                text: qsTr("Свойства")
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
                width: parent.width - 2 * Theme.padding
                x: Theme.padding
                y: Theme.padding
                spacing: Theme.spacing * 2

                Label {
                    text: qsTr("Цилиндр 1")
                    color: Theme.text
                    font.bold: true
                    font.pixelSize: Theme.fontSizeLarge
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: Theme.border
                }

                Label {
                    text: qsTr("Геометрия")
                    color: Theme.textMuted
                    font.pixelSize: Theme.fontSizeSmall
                    font.bold: true
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 4

                    Label { text: qsTr("Радиус, мм"); color: Theme.text; font.pixelSize: Theme.fontSizeSmall }
                    TextField {
                        Layout.fillWidth: true
                        text: "100.0"
                        selectByMouse: true
                        validator: DoubleValidator { bottom: 0.0; decimals: 3; notation: DoubleValidator.StandardNotation }
                    }
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 4

                    Label { text: qsTr("Высота, мм"); color: Theme.text; font.pixelSize: Theme.fontSizeSmall }
                    TextField {
                        Layout.fillWidth: true
                        text: "200.0"
                        selectByMouse: true
                        validator: DoubleValidator { bottom: 0.0; decimals: 3; notation: DoubleValidator.StandardNotation }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: Theme.border
                }

                Label {
                    text: qsTr("Положение")
                    color: Theme.textMuted
                    font.pixelSize: Theme.fontSizeSmall
                    font.bold: true
                }

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 4

                    Label { text: qsTr("Z (автоматически), мм"); color: Theme.textMuted; font.pixelSize: Theme.fontSizeSmall }
                    TextField {
                        Layout.fillWidth: true
                        text: "0.0"
                        readOnly: true
                        enabled: false
                        selectByMouse: true
                    }
                }

                Item { Layout.fillHeight: true; Layout.minimumHeight: 12 }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: Theme.spacing

                    Button {
                        text: qsTr("Применить")
                        Layout.fillWidth: true
                        highlighted: true
                    }
                    Button {
                        text: qsTr("Отмена")
                        Layout.fillWidth: true
                        flat: true
                    }
                }
            }
        }
    }
}