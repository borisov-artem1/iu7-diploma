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
                text: qsTr("Дерево геометрической модели")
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
            currentIndex: 3
            model: ListModel {
                ListElement { label: "Вакуумная камера"; depth: 0; kind: "root" }
                ListElement { label: "Диск 1"; depth: 1; kind: "disk" }
                ListElement { label: "Цилиндр 1"; depth: 1; kind: "cylinder" }
                ListElement { label: "Диск 2"; depth: 1; kind: "disk" }
                ListElement { label: "Цилиндр 2"; depth: 1; kind: "cylinder" }
                ListElement { label: "Диск 3"; depth: 1; kind: "disk" }
            }

            delegate: ItemDelegate {
                id: delegateRoot
                width: ListView.view.width
                height: 29
                highlighted: ListView.isCurrentItem

                background: Rectangle {
                    radius: 3
                    color: delegateRoot.highlighted ? Theme.accentSoft
                         : delegateRoot.hovered ? Theme.panelHover : "transparent"
                    border.color: delegateRoot.highlighted ? "#b8d4f3" : "transparent"
                }

                contentItem: RowLayout {
                    spacing: 7
                    Item { Layout.preferredWidth: model.depth * 17 + 3 }
                    
                    Image {
                        Layout.preferredWidth: 18
                        Layout.preferredHeight: 18
                        Layout.alignment: Qt.AlignVCenter
                        fillMode: Image.PreserveAspectFit
                        smooth: true
                        mipmap: true
                        
                        source: {
                            if (model.kind === "root") return "qrc:/qt/qml/VacuumDesorption/src/presentation/resources/cube.png"
                            if (model.kind === "disk") return "qrc:/qt/qml/VacuumDesorption/src/presentation/resources/disk_without_hole.png"
                            if (model.kind === "cylinder") return "qrc:/qt/qml/VacuumDesorption/src/presentation/resources/cylinder_without_hole.png"
                            return ""
                        }
                    }

                    Text {
                        Layout.fillWidth: true
                        text: model.label
                        color: Theme.text
                        font.pixelSize: Theme.fontSizeNormal
                        elide: Text.ElideRight
                    }
                }
                onClicked: treeView.currentIndex = index
            }
        }
        Item { Layout.fillHeight: true }
    }
}
