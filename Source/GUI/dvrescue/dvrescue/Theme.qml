pragma Singleton
import QtQuick 2.12
import Qt.labs.settings 1.0

// Application-wide color theme.
// mode: Theme.modeSystem follows the operating system color scheme,
//       Theme.modeLight / Theme.modeDark force the corresponding appearance.
QtObject {
    id: theme

    readonly property int modeSystem: 0
    readonly property int modeLight: 1
    readonly property int modeDark: 2

    property int mode: modeSystem

    property Settings settings: Settings {
        category: "Appearance"
        property alias themeMode: theme.mode
    }

    property SystemPalette systemPalette: SystemPalette {
        colorGroup: SystemPalette.Active
    }

    // Qt >= 6.5 exposes the platform color scheme (0: unknown, 1: light, 2: dark),
    // older versions only provide the platform palette.
    readonly property bool systemDark: {
        var hints = Qt.styleHints
        if (hints && hints.colorScheme !== undefined && hints.colorScheme !== 0)
            return hints.colorScheme === 2
        return systemPalette.window.hslLightness < 0.5
    }

    readonly property bool dark: mode === modeDark || (mode === modeSystem && systemDark)

    // main window and navigation area (dark in both modes)
    readonly property color windowColor: "#2e3436"

    // generic content
    readonly property color textColor: dark ? "#e0e0e0" : "black"
    readonly property color linkColor: dark ? "#8ab4f8" : "blue"
    readonly property color iconColor: dark ? "#e0e0e0" : "black"
    readonly property color contentBackgroundColor: dark ? "#252525" : "white"
    readonly property color panelColor: dark ? "#3a3a3a" : "#ffffff"
    readonly property color debugBackgroundColor: dark ? "#cc303030" : "#ccffffff"

    // tables
    readonly property color rowEvenColor: dark ? "#2b2b2b" : "#e3e3e3"
    readonly property color rowOddColor: dark ? "#353535" : "#f3f3f3"
    readonly property color delegateEvenColor: dark ? "#2b2b2b" : "gray"
    readonly property color delegateOddColor: dark ? "#353535" : "lightgray"
    readonly property color busyOverlayColor: dark ? "#606060" : "lightgray"
    readonly property color loupeEvenColor: dark ? "#2b2b2b" : "white"
    readonly property color loupeOddColor: dark ? "#2e2e2e" : "#fefefe"

    // split view handles
    readonly property color splitHandleColor: dark ? "#2e3436" : "white"
    readonly property color splitHandleInnerColor: dark ? "#555555" : "lightgray"

    // plots
    readonly property color plotBackgroundColor: dark ? "#1e1e1e" : "Cornsilk"
}
