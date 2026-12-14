import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import VacuumDesorption

ToolBar {
    id: root
    implicitHeight: Theme.toolbarHeight
    padding: 6

    background: Rectangle {
        color: Theme.panelBackground
        Rectangle {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            height: 1
            color: Theme.border
        }
    }

    RowLayout {
        anchors.fill: parent
        spacing: 3

        component ToolAction: Item {
            id: actionRoot
            property string caption: ""
            property url iconSource: ""
            property bool enabledAction: true
            signal triggered()
            implicitWidth: 76
            Layout.fillHeight: true

            Rectangle {
                anchors.fill: parent
                anchors.margins: 2
                radius: 5
                color: mouse.containsMouse ? Theme.panelHover : "transparent"
                border.color: mouse.containsMouse ? Theme.border : "transparent"
            }

            Column {
                anchors.centerIn: parent
                spacing: 5
                
                Image {
                    anchors.horizontalCenter: parent.horizontalCenter
                    source: actionRoot.iconSource
                    width: 26
                    height: 26
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    mipmap: true
                    opacity: actionRoot.enabledAction ? 1.0 : 0.4
                }

                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: actionRoot.caption
                    font.pixelSize: 11
                    horizontalAlignment: Text.AlignHCenter
                    color: actionRoot.enabledAction ? Theme.text : Theme.textMuted
                }
            }

            MouseArea {
                id: mouse
                anchors.fill: parent
                hoverEnabled: true
                enabled: actionRoot.enabledAction
                cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
                onClicked: actionRoot.triggered()
            }
        }

        component Separator: Rectangle {
            Layout.preferredWidth: 1
            Layout.preferredHeight: 48
            Layout.alignment: Qt.AlignVCenter
            color: Theme.border
            Layout.leftMargin: 3
            Layout.rightMargin: 3
        }

        ToolAction { 
            caption: qsTr("Создать")
            iconSource: "qrc:/qt/qml/VacuumDesorption/src/presentation/resources/create_file.png"
        }

        ToolAction {
            caption: qsTr("Открыть")
            iconSource: "qrc:/qt/qml/VacuumDesorption/src/presentation/resources/open_file.png"
        }

        ToolAction { 
            caption: qsTr("Сохранить")
            iconSource: "qrc:/qt/qml/VacuumDesorption/src/presentation/resources/save_file.png"
        }
        Separator {}
        
        ToolAction {
            caption: qsTr("Отменить")
            iconSource: "qrc:/qt/qml/VacuumDesorption/src/presentation/resources/cancel_file.png"
        }

        ToolAction {
            caption: qsTr("Повторить")
            iconSource: "qrc:/qt/qml/VacuumDesorption/src/presentation/resources/retrieve_file.png"
        }
        Separator {}

        ToolAction {
            caption: qsTr("Проверить\nгеометрию")
            iconSource: "qrc:/qt/qml/VacuumDesorption/src/presentation/resources/cube.png"
        }
        Separator {}
        
        ToolAction {
            caption: qsTr("Запустить\nрасчёт")
            iconSource: "qrc:/qt/qml/VacuumDesorption/src/presentation/resources/calculation.png"
        }
        Separator {}
        
        ToolAction {
            caption: qsTr("Аналитика")
            iconSource: "qrc:/qt/qml/VacuumDesorption/src/presentation/resources/analytics.png"
        }

        ToolAction {
            caption: qsTr("Настройки")
            iconSource: "qrc:/qt/qml/VacuumDesorption/src/presentation/resources/settings.png"
        }

        Item { Layout.fillWidth: true }
    }
}
