import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "../themes"

Rectangle {
    id: root
    implicitHeight: Theme.statusBarHeight
    color: Theme.panelHeaderBackground

    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top }
        height: 1
        color: Theme.border
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: Theme.padding
        anchors.rightMargin: Theme.padding
        spacing: Theme.padding

        Label {
            text: qsTr("Модель корректна")
            color: Theme.success
            font.pixelSize: Theme.fontSizeSmall
        }

        Rectangle { width: 1; height: 12; color: Theme.border }

        Label {
            text: qsTr("Объектов: 5")
            color: Theme.text
            font.pixelSize: Theme.fontSizeSmall
        }

        Rectangle { width: 1; height: 12; color: Theme.border }

        Label {
            text: qsTr("Единицы: мм")
            color: Theme.text
            font.pixelSize: Theme.fontSizeSmall
        }

        Item { Layout.fillWidth: true }

        Label {
            text: qsTr("Готово")
            color: Theme.textMuted
            font.pixelSize: Theme.fontSizeSmall
        }
    }
}