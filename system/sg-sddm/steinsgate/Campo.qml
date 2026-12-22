import QtQuick

FocusScope {
    id: c
    property real s: 1
    property string etiqueta
    property alias texto: entrada.text
    property alias modo: entrada.echoMode
    property bool fallo: false
    signal aceptado()

    width: 420 * s
    height: 48 * s

    Rectangle {
        anchors.fill: parent
        radius: 2
        color: config.panel
        border.width: Math.max(1, Math.round(c.s))
        border.color: c.fallo ? config.error : entrada.activeFocus ? config.acento : config.apagado
        Behavior on border.color { ColorAnimation { duration: 180 } }
    }
    Text {
        id: rotulo
        anchors { left: parent.left; leftMargin: 14 * c.s; verticalCenter: parent.verticalCenter }
        text: c.etiqueta + " >"
        color: entrada.activeFocus ? config.acento : config.tenue
        font { family: config.fuente; pixelSize: 15 * c.s }
    }
    TextInput {
        id: entrada
        focus: true
        activeFocusOnTab: true
        anchors { left: rotulo.right; leftMargin: 10 * c.s; right: parent.right; rightMargin: 14 * c.s; verticalCenter: parent.verticalCenter }
        clip: true
        color: config.tinta
        selectionColor: config.apagado
        selectedTextColor: config.tinta
        selectByMouse: true
        passwordCharacter: "•"
        font { family: config.fuente; pixelSize: 17 * c.s }
        onTextEdited: c.fallo = false
        onAccepted: c.aceptado()
    }
}
