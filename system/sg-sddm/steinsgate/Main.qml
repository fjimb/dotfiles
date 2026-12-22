import QtQuick

Rectangle {
    id: raiz
    width: 1920
    height: 1080
    color: "#0b0b0b"

    readonly property real s: Math.min(width / 1920, height / 1080)
    property int sesion: Math.max(0, sessionModel.lastIndex)
    property bool ocupado: false

    function entrar() {
        if (ocupado) return
        if (usuario.texto === "") { usuario.forceActiveFocus(); return }
        ocupado = true
        aviso.mostrar("Conectando con la línea de mundo…", false)
        sddm.login(usuario.texto, clave.texto, sesion)
    }
    function cambiarSesion(d) {
        if (sesiones.count > 0) sesion = (sesion + d + sesiones.count) % sesiones.count
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            raiz.ocupado = false
            clave.texto = ""
            clave.fallo = true
            clave.forceActiveFocus()
            aviso.mostrar("Contraseña incorrecta. Línea de mundo equivocada.", true)
        }
        function onInformationMessage(message) { aviso.mostrar(message, true) }
    }

    Image {
        anchors.fill: parent
        source: Qt.resolvedUrl(config.fondo)
        fillMode: Image.PreserveAspectCrop
    }

    // Nombres de las sesiones instaladas
    Repeater {
        id: sesiones
        model: sessionModel
        Item { readonly property string nombre: model.name; visible: false }
    }

    Repeater {
        id: usuarios
        model: userModel
        Item { readonly property string nombre: model.name; visible: false }
    }

    Item {
        anchors.fill: parent
        visible: primaryScreen

        Column {
            id: panel
            x: 176 * raiz.s
            y: 420 * raiz.s
            spacing: 14 * raiz.s

            Campo {
                id: usuario
                s: raiz.s
                etiqueta: "usuario"
                texto: userModel.lastUser
                onAceptado: clave.forceActiveFocus()
            }
            Campo {
                id: clave
                s: raiz.s
                etiqueta: "clave"
                modo: TextInput.Password
                onAceptado: raiz.entrar()
            }

            Item {
                id: selector
                width: panel.width
                height: 28 * raiz.s
                activeFocusOnTab: true
                readonly property bool activo: activeFocus || zonaSesion.containsMouse
                Keys.onLeftPressed: raiz.cambiarSesion(-1)
                Keys.onRightPressed: raiz.cambiarSesion(1)
                Keys.onSpacePressed: raiz.cambiarSesion(1)
                Keys.onReturnPressed: clave.forceActiveFocus()
                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    text: "sesión: ‹ " + (sesiones.count > 0 && sesiones.itemAt(raiz.sesion) ? sesiones.itemAt(raiz.sesion).nombre : "—") + " ›"
                    color: selector.activo ? config.acento : config.tinta
                    style: Text.Outline; styleColor: "#0b0b0b"
                    font { family: config.fuente; pixelSize: 14 * raiz.s }
                }
                MouseArea {
                    id: zonaSesion
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: raiz.cambiarSesion(1)
                }
            }

            Text {
                id: aviso
                property string mensaje
                property bool esError: false
                function mostrar(t, e) { mensaje = t; esError = e }
                text: mensaje !== "" ? mensaje : keyboard.capsLock ? "Bloq Mayús está activado" : "El Psy Kongroo."
                color: esError ? config.error : mensaje === "" && !keyboard.capsLock ? config.tinta : config.acento
                style: Text.Outline; styleColor: "#0b0b0b"
                font { family: config.fuente; pixelSize: 14 * raiz.s }
            }
        }

        Column {
            anchors { left: parent.left; leftMargin: 48 * raiz.s; bottom: parent.bottom; bottomMargin: 56 * raiz.s }
            Text {
                id: hora
                color: config.tinta
                font { family: config.fuente; pixelSize: 96 * raiz.s; weight: Font.DemiBold; letterSpacing: -3 * raiz.s }
            }
            Text {
                id: fecha
                color: config.tinta
                font { family: config.fuente; pixelSize: 30 * raiz.s }
            }
            Timer {
                interval: 1000; running: true; repeat: true; triggeredOnStart: true
                onTriggered: {
                    const d = new Date()
                    hora.text = Qt.formatTime(d, "HH:mm")
                    fecha.text = d.toLocaleDateString(Qt.locale("es_CL"), "dddd, d 'de' MMMM 'de' yyyy")
                }
            }
        }

        Row {
            anchors { right: parent.right; rightMargin: 40 * raiz.s; bottom: parent.bottom; bottomMargin: 52 * raiz.s }
            Boton { s: raiz.s; texto: "Suspender"; icono: "suspender"; onPulsado: sddm.suspend() }
            Boton { s: raiz.s; texto: "Reiniciar"; icono: "reiniciar"; onPulsado: sddm.reboot() }
            Boton { s: raiz.s; texto: "Apagar"; icono: "apagar"; onPulsado: sddm.powerOff() }
        }
    }

    Component.onCompleted: {
        // Primera vez: propone el único usuario y la sesión de theme.conf
        if (userModel.lastUser === "") {
            if (usuarios.count === 1) usuario.texto = usuarios.itemAt(0).nombre
            for (let i = 0; i < sesiones.count; i++)
                if (sesiones.itemAt(i).nombre.startsWith(config.sesion)) sesion = i
        }
        (usuario.texto === "" ? usuario : clave).forceActiveFocus()
    }
}
