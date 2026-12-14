import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import VacuumDesorption

Rectangle {
    implicitHeight: Theme.statusBarHeight
    color: Theme.panelHeaderBackground
    border.color: Theme.border

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 12
        spacing: 8

        Rectangle {
            width: 8
            height: 8
            radius: 4
            color: Theme.success
        }
        Label {
            text: qsTr("Готово")
            color: Theme.text
            font.pixelSize: Theme.fontSizeSmall
        }
        Rectangle { width: 1; height: 14; color: Theme.border }
        Label {
            text: qsTr("Объектов: 5")
            color: Theme.textMuted
            font.pixelSize: Theme.fontSizeSmall
        }
        Item { Layout.fillWidth: true }
        Label {
            text: qsTr("Масштаб: 100%")
            color: Theme.textMuted
            font.pixelSize: Theme.fontSizeSmall
        }
        Label {
            text: qsTr("Координаты: (0.0, 0.0, 0.0)")
            color: Theme.textMuted
            font.pixelSize: Theme.fontSizeSmall
        }
    }
}
