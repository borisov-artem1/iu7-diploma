pragma Singleton
import QtQuick

QtObject {
    readonly property color background: '#e4e6e9'
    readonly property color panelBackground: "#ffffff"
    readonly property color panelHeaderBackground: "#f4f6f9"
    readonly property color panelHover: "#e8f1fc"
    readonly property color viewportBackground: "#fbfcfe"
    readonly property color border: "#cbd2dc"
    readonly property color borderStrong: "#aeb8c6"
    readonly property color text: "#202938"
    readonly property color textMuted: "#687386"
    readonly property color accent: "#2878d0"
    readonly property color accentHover: "#1d67b5"
    readonly property color accentSoft: "#e5f0fc"
    readonly property color tabSelected: "#e6f2ff"
    readonly property color tabSelectedBorder: "#c5ddf7"
    readonly property color error: "#c83e46"
    readonly property color success: "#26945c"
    readonly property color warning: "#c58a16"

    readonly property int padding: 8
    readonly property int panelRadius: 6
    readonly property int controlRadius: 5
    readonly property int spacing: 6
    readonly property int panelHeaderHeight: 34
    readonly property int menuBarHeight: 32
    readonly property int toolbarHeight: 82
    readonly property int statusBarHeight: 27
    readonly property int fontSizeSmall: 11
    readonly property int fontSizeNormal: 12
    readonly property int fontSizeLarge: 14
}
