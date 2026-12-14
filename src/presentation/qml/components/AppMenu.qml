import QtQuick
import QtQuick.Controls

import VacuumDesorption

Menu {
    background: Rectangle {
        implicitWidth: 220
        color: Theme.panelBackground
        border.color: Theme.border
        radius: 4
    }

    delegate: MenuItem {
        
        id: menuItem
        contentItem: Text {
            text: menuItem.text
            font: menuItem.font
            color: Theme.text
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }

        background: Rectangle {
            implicitHeight: 28
            color: menuItem.highlighted ? Theme.border : "transparent"
            radius: 2
        }
    }
}