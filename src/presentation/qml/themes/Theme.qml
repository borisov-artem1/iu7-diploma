pragma Singleton
import QtQuick 2.15

QtObject {

    // цвета
    readonly property color background:            "#1e1f22"
    readonly property color panelBackground:       "#2b2d30"
    readonly property color panelHeaderBackground: "#35373b"
    readonly property color panelHover:            "#3c3f44"
    readonly property color viewportBackground:    "#15161a"
    readonly property color border:                "#43454a"
    readonly property color text:                  "#dfe1e5"
    readonly property color textMuted:             "#8b8d94"
    readonly property color accent:                "#3574f0"
    readonly property color accentHover:           "#4a82f2"
    readonly property color error:                 "#f75464"
    readonly property color success:               "#43a047"
    readonly property color warning:               "#f0a932"

    // размеры
    readonly property int padding:            8
    readonly property int spacing:            6
    readonly property int panelHeaderHeight:  28
    readonly property int toolbarHeight:      40
    readonly property int statusBarHeight:    24
    readonly property int minPanelWidth:      200
    readonly property int defaultLeftWidth:   260
    readonly property int defaultRightWidth:  300

    // шрифты
    readonly property string monoFont: "Menlo, Consolas, 'Courier New', monospace"
    readonly property int fontSizeSmall:  11
    readonly property int fontSizeNormal: 12
    readonly property int fontSizeLarge:  14
}