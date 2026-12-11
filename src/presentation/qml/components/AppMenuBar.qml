import QtQuick 2.15
import QtQuick.Controls 2.15

import "../themes"

MenuBar {
    id: root

    background: Rectangle {
        implicitHeight: 28
        color: Theme.panelHeaderBackground

        Rectangle {
            anchors { left: parent.left; right: parent.right; bottom: parent.bottom }
            height: 1
            color: Theme.border
        }
    }

    Menu {
        title: qsTr("Файл")
        Action { text: qsTr("Новая модель");  shortcut: "Ctrl+N" }
        Action { text: qsTr("Открыть...");    shortcut: "Ctrl+O" }
        MenuSeparator {}

        Action { text: qsTr("Сохранить");     shortcut: "Ctrl+S" }
        Action { text: qsTr("Сохранить как...")}
        MenuSeparator {}

        Action { text: qsTr("Экспортировать результат в CSV")}
        MenuSeparator {}

        Action { text: qsTr("Выйти");         shortcut: "Ctrl+Q"
            onTriggered: Qt.quit() }
    }

    Menu {
        title: qsTr("Правка")

        Action { text: qsTr("Отменить");   shortcut: "Ctrl+Z" }
        Action { text: qsTr("Повторить");  shortcut: "Ctrl+Y" }
        MenuSeparator {}

        Action { text: qsTr("Копировать"); shortcut: "Ctrl+C" }
        Action { text: qsTr("Удалить");    shortcut: "Del"    }
    }

    Menu {
        title: qsTr("Вид")

        Menu {
            title: qsTr("Режим отображения")
            Action { text: qsTr("2D"); checkable: true; checked: true }
            Action { text: qsTr("3D"); checkable: true }
        }

        Action { text: qsTr("Координатная сетка"); checkable: true; checked: true }
        Action { text: qsTr("Отображать размеры"); checkable: true; checked: true }
        MenuSeparator {}

        Action { text: qsTr("Сбросить камеру") }
        Action { text: qsTr("Отобразить окно ошибок") }
    }

    Menu {
        title: qsTr("Модель")
        Action { text: qsTr("Создать диск...") }
        Action { text: qsTr("Создать цилиндр...") }
        MenuSeparator {}

        Action { text: qsTr("Проверить геометрию") }
        Action { text: qsTr("Свойства модели") }
    }

    Menu {
        title: qsTr("Моделирование")
        Action { text: qsTr("Настройки моделирования") }
        MenuSeparator {}
        Action { text: qsTr("Запустить расчет") }
        Action { text: qsTr("Остановить расчет") }
        MenuSeparator {}
        Action { text: qsTr("История расчетов") }
    }

    Menu {
        title: qsTr("Аналитика")
        Action { text: qsTr("Запустить статистический анализ") }
        Action { text: qsTr("Результаты аналитики") }
        Action { text: qsTr("Построить графики") }
    }

    Menu {
        title: qsTr("Справка")
        Action { text: qsTr("Документация") }
        MenuSeparator {}
        Action { text: qsTr("О программе")}
    }
}