import QtQuick
import QtQuick.Shapes
import "FaceMath.js" as FaceMath

FaceBase {
    id: face

    // 24 hour, as the board shows it. The app sets this from the clock
    // format chosen in Settings.
    property string timeFormat: "HH:mm"

    readonly property date now: reading("now", new Date(2026, 10, 17, 14, 32)) ?? new Date()
    readonly property real cpuTemp: number("cpuTemp", 54)
    readonly property real liquidTemp: number("liquidTemp", 34)
    // With one of the two not known, the other's pill takes the middle.
    readonly property bool pillPair: has(cpuTemp) && has(liquidTemp)

    readonly property color ink: themeColour("ink", "#ffffff")
    readonly property color accent: themeColour("accent", "#4f7dff")
    readonly property color accentDeep: themeColour("accentDeep", "#a45cf0")
    readonly property color ground: themed ? Qt.rgba(accent.r * 0.035, accent.g * 0.035, accent.b * 0.035, 1) : "#060710"
    readonly property color firstGlow: themed ? Qt.rgba(accent.r * 0.75, accent.g * 0.75, accent.b * 0.75, 1) : "#4f7dff"
    readonly property color secondGlow: accentDeep
    readonly property color thirdGlow: themed ? FaceMath.mix(accent, accentDeep, 0.5) : "#f0778f"

    Rectangle {
        width: 640
        height: 640
        color: face.ground
    }

    Shape {
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
            strokeColor: "transparent"
            fillGradient: RadialGradient {
                centerX: 150; centerY: 170; centerRadius: 330
                focalX: 150; focalY: 170
                GradientStop { position: 0; color: FaceMath.alpha(face.firstGlow, 0.75) }
                GradientStop { position: 1; color: FaceMath.alpha(face.firstGlow, 0) }
            }
            PathRectangle { width: 640; height: 640 }
        }

        ShapePath {
            strokeColor: "transparent"
            fillGradient: RadialGradient {
                centerX: 520; centerY: 250; centerRadius: 300
                focalX: 520; focalY: 250
                GradientStop { position: 0; color: FaceMath.alpha(face.secondGlow, 0.6) }
                GradientStop { position: 1; color: FaceMath.alpha(face.secondGlow, 0) }
            }
            PathRectangle { width: 640; height: 640 }
        }

        ShapePath {
            strokeColor: "transparent"
            fillGradient: RadialGradient {
                centerX: 330; centerY: 600; centerRadius: 330
                focalX: 330; focalY: 600
                GradientStop { position: 0; color: FaceMath.alpha(face.thirdGlow, 0.6) }
                GradientStop { position: 1; color: FaceMath.alpha(face.thirdGlow, 0) }
            }
            PathRectangle { width: 640; height: 640 }
        }
    }

    FaceText {
        baseY: 204
        size: 36
        font.weight: 500
        color: face.ink
        opacity: 0.85
        text: Qt.locale().toString(face.now, "dddd d MMMM")
    }

    FaceText {
        baseY: 372
        size: 196
        spacing: -7
        font.weight: 300
        color: face.ink
        text: Qt.locale().toString(face.now, face.timeFormat)
    }

    Rectangle {
        visible: face.has(face.cpuTemp)
        x: face.pillPair ? 128 : 230
        y: 430
        width: 180
        height: 72
        radius: 36
        color: Qt.rgba(0, 0, 0, 0.34)
    }

    FaceText {
        visible: face.has(face.cpuTemp)
        cx: face.pillPair ? 218 : 320
        baseY: 479
        size: 36
        font.weight: 500
        color: face.ink
        text: qsTr("%1° %2").arg(FaceMath.digits(face.cpuTemp)).arg(face.leadName.toLowerCase())
    }

    Rectangle {
        visible: face.has(face.liquidTemp)
        x: face.pillPair ? 332 : 230
        y: 430
        width: 180
        height: 72
        radius: 36
        color: Qt.rgba(0, 0, 0, 0.34)
    }

    FaceText {
        visible: face.has(face.liquidTemp)
        cx: face.pillPair ? 422 : 320
        baseY: 479
        size: 36
        font.weight: 500
        color: face.ink
        text: qsTr("%1° liq").arg(FaceMath.digits(face.liquidTemp))
    }

    Mark {
        visible: face.showMark
        x: 300
        y: 542
        size: 40
        colour: face.ink
    }
}
