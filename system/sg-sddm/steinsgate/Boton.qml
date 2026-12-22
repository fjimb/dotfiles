import QtQuick

// Botón sobrio: cuadro oscuro, borde cobrizo, ámbar al activarse
FocusScope {
    id: b
    property string texto
    property string icono
    property real s: 1
    readonly property bool activo: activeFocus || zona.containsMouse
    signal pulsado()

    width: 116 * s
    height: 76 * s
    activeFocusOnTab: true
    Keys.onReturnPressed: pulsado()
    Keys.onEnterPressed: pulsado()
    Keys.onSpacePressed: pulsado()

    Rectangle {
        id: cuadro
        anchors.horizontalCenter: parent.horizontalCenter
        width: 44 * b.s; height: width
        radius: 2
        color: zona.pressed ? "#cc5a3a24" : config.panel
        border.width: Math.max(1, Math.round(b.s))
        border.color: b.activo ? config.acento : config.apagado
        Behavior on border.color { ColorAnimation { duration: 180 } }
        Image {
            anchors.centerIn: parent
            width: 20 * b.s; height: width
            sourceSize: Qt.size(width, height)
            source: Qt.resolvedUrl("icons/" + b.icono + (b.activo ? "-on.svg" : ".svg"))
        }
    }
    Text {
        anchors { top: cuadro.bottom; topMargin: 10 * b.s; horizontalCenter: parent.horizontalCenter }
        text: b.texto
        color: b.activo ? config.acento : config.tinta
        font { family: config.fuente; pixelSize: 12 * b.s; letterSpacing: 1.5 * b.s; capitalization: Font.AllUppercase }
    }
    MouseArea {
        id: zona
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: b.pulsado()
    }
}
