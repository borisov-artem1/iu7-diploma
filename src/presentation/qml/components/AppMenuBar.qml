import QtQuick
import QtQuick.Controls
import VacuumDesorption

MenuBar {
    id: root
    implicitHeight: Theme.menuBarHeight
    padding: 0
    leftPadding: 8
    rightPadding: 8
    spacing: 2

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

    delegate: MenuBarItem {
        id: menuItem
        contentItem: Text {
            text: menuItem.text
            color: menuItem.highlighted ? Theme.accent : Theme.text
            font.pixelSize: Theme.fontSizeNormal
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter
        }
        background: Rectangle {
            radius: 4
            color: menuItem.highlighted ? Theme.accentSoft : "transparent"
        }
    }

    AppMenu {
        title: qsTr("Файл")
        Action { text: qsTr("Новая модель"); shortcut: "Ctrl+N" }
        Action { text: qsTr("Открыть…"); shortcut: "Ctrl+O" }
        MenuSeparator {}
        Action { text: qsTr("Сохранить"); shortcut: "Ctrl+S" }
        Action { text: qsTr("Сохранить как…") }
        MenuSeparator {}
        Action { text: qsTr("Экспортировать результат в CSV") }
        MenuSeparator {}
        Action { text: qsTr("Выход"); shortcut: "Ctrl+Q"; onTriggered: Qt.quit() }
    }

    AppMenu {
        title: qsTr("Правка")
        Action { text: qsTr("Отменить"); shortcut: "Ctrl+Z" }
        Action { text: qsTr("Повторить"); shortcut: "Ctrl+Y" }
        MenuSeparator {}
        Action { text: qsTr("Удалить"); shortcut: "Del" }
    }

    AppMenu {
        title: qsTr("Вид")
        Action { text: qsTr("Координатная сетка"); checkable: true; checked: true }
        Action { text: qsTr("Отображать размеры"); checkable: true; checked: true }
        MenuSeparator {}
        Action { text: qsTr("Сбросить камеру") }
    }

    AppMenu {
        title: qsTr("Модель")
        Action { text: qsTr("Создать диск…") }
        Action { text: qsTr("Создать цилиндр…") }
        MenuSeparator {}
        Action { text: qsTr("Проверить геометрию") }
        Action { text: qsTr("Свойства модели") }
    }

    AppMenu {
        title: qsTr("Моделирование")
        Action { text: qsTr("Настройки моделирования") }
        MenuSeparator {}
        Action { text: qsTr("Запустить расчёт") }
        Action { text: qsTr("Остановить расчёт") }
    }

    AppMenu {
        title: qsTr("Аналитика")
        Action { text: qsTr("Запустить статистический анализ") }
        Action { text: qsTr("Результаты аналитики") }
    }

    AppMenu {
        title: qsTr("Справка")
        Action { text: qsTr("Документация") }
        Action { text: qsTr("О программе") }
    }
}
