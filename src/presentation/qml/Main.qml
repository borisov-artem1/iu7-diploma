import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "qrc:/src/presentation/qml/themes/"
import "qrc:/src/presentation/qml/components/"

ApplicationWindow {
    id: root
    width: 1366
    height: 820
    minimumWidth: 1024
    minimumHeight: 600
    visible: true
    title: qsTr("Моделирование десорбции в вакуумной камере")
    color: Theme.background

    menuBar: AppMenuBar { id: menuBar }
    header:  AppToolBar { id: toolBar  }
    footer:  AppStatusBar { id: statusBar }

    SplitView {
        anchors.fill: parent
        orientation: Qt.Vertical

        handle: Rectangle {
            implicitHeight: 4
            color: Theme.border
        }

        SplitView {
            SplitView.fillHeight: true
            orientation: Qt.Horizontal

            handle: Rectangle {
                implicitWidth: 4
                color: Theme.border
            }

            ModelTree {
                SplitView.minimumWidth: Theme.minPanelWidth
                SplitView.preferredWidth: Theme.defaultLeftWidth
                SplitView.maximumWidth: 420
            }

            Viewport {
                SplitView.fillWidth: true
                SplitView.minimumWidth: 400
            }

            PropertiesPanel {
                SplitView.minimumWidth: Theme.minPanelWidth
                SplitView.preferredWidth: Theme.defaultRightWidth
                SplitView.maximumWidth: 420
            }
        }

        ConsolePanel {
            SplitView.minimumHeight: 100
            SplitView.preferredHeight: 180
            SplitView.maximumHeight: 400
        }
    }
}