import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import VacuumDesorption

ApplicationWindow {
    id: root
    width: 1440
    height: 900
    minimumWidth: 1050
    minimumHeight: 680
    visible: true
    title: qsTr("Моделирование десорбции — Новая модель")
    color: Theme.background

    header: ColumnLayout {
        spacing: 0
        AppMenuBar {
            Layout.fillWidth: true
            Layout.preferredHeight: Theme.menuBarHeight
        }
        AppToolBar {
            Layout.fillWidth: true
            Layout.preferredHeight: Theme.toolbarHeight
        }
    }

    footer: AppStatusBar {
        Layout.fillWidth: true
    }

    SplitView {
        anchors.fill: parent
        anchors.margins: 3
        orientation: Qt.Vertical
        handle: Rectangle {
            implicitHeight: 10
            color: Theme.background
            Rectangle {
                anchors.centerIn: parent
                width: 42
                height: 2
                radius: 1
                color: Theme.borderStrong
            }
        }

        SplitView {
            SplitView.fillHeight: true
            SplitView.preferredHeight: 570
            orientation: Qt.Horizontal
            handle: Rectangle {
                implicitWidth: 4
                color: Theme.background
                Rectangle {
                    anchors.centerIn: parent
                    width: 2
                    height: 38
                    radius: 1
                    color: Theme.borderStrong
                }
            }

            ModelTree {
                SplitView.minimumWidth: 205
                SplitView.preferredWidth: 270
                SplitView.maximumWidth: 360
            }

            Viewport {
                SplitView.fillWidth: true
                SplitView.minimumWidth: 420
            }

            PropertiesPanel {
                SplitView.minimumWidth: 245
                SplitView.preferredWidth: 290
                SplitView.maximumWidth: 360
            }
        }

        ConsolePanel {
            SplitView.minimumHeight: 115
            SplitView.preferredHeight: 175
            SplitView.maximumHeight: 290
        }
    }
}
