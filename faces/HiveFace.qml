import QtQuick
import "FaceMath.js" as FaceMath

FaceBase {
    id: face

    readonly property real cpuTemp: number("cpuTemp", 54)
    readonly property real gpuTemp: number("gpuTemp", 61)
    readonly property real liquidTemp: number("liquidTemp", 34)

    ShaderEffect {
        // The ripple repeats every 2.6 seconds; keeping the number small
        // keeps it exact in the shader however long the PC has been on.
        property real time: FaceMath.wrap(face.time, 2.6)

        width: 640
        height: 640
        fragmentShader: Qt.resolvedUrl("shaders/hive.frag.qsb")
    }

    FaceText {
        baseY: 236
        size: 26
        spacing: 7
        font.weight: 600
        text: qsTr("CPU")
    }

    Reading {
        baseY: 372
        size: 150
        value: FaceMath.digits(face.cpuTemp)
        fitWidth: 330
    }

    FaceText {
        baseY: 424
        size: 22
        font.weight: 500
        opacity: 0.78
        text: face.joined([face.has(face.gpuTemp) ? qsTr("GPU %1°").arg(FaceMath.digits(face.gpuTemp)) : "",
                           face.has(face.liquidTemp) ? qsTr("LIQ %1°").arg(FaceMath.digits(face.liquidTemp)) : ""], qsTr(" · "))
    }

    Mark {
        visible: face.showMark
        x: 307
        y: 457
        size: 26
    }
}
