import QtQuick 2.0;
import calamares.slideshow 1.0;

Presentation
{
    id: presentation

    function nextSlide() { presentation.goToNextSlide(); }

    Timer {
        id: advanceTimer
        interval: 9000
        running: presentation.activatedInCalamares
        repeat: true
        onTriggered: nextSlide()
    }

    Slide {
        Rectangle { anchors.fill: parent; color: "#0b1220" }
        Text {
            anchors.centerIn: parent
            width: parent.width * 0.8
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
            color: "#e8f1ff"; font.pixelSize: 22
            text: "<b>Bienvenido a SpireZero OS</b><br/><br/>Arranca, inicia sesión y ponte a crear."
        }
    }
    Slide {
        Rectangle { anchors.fill: parent; color: "#0b1220" }
        Text {
            anchors.centerIn: parent
            width: parent.width * 0.8
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
            color: "#e8f1ff"; font.pixelSize: 20
            text: "<b>Todo listo para programar</b><br/><br/>VS Code, Neovim, Node, Python, Rust, Go, Java, C/C++, .NET, Docker y GitHub CLI ya vienen instalados."
        }
    }
    Slide {
        Rectangle { anchors.fill: parent; color: "#0b1220" }
        Text {
            anchors.centerIn: parent
            width: parent.width * 0.8
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
            color: "#e8f1ff"; font.pixelSize: 20
            text: "<b>Crea y juega</b><br/><br/>Godot, Blender, Krita, LibreSprite y Audacity para crear. Steam, Proton, GameMode y MangoHud para jugar."
        }
    }
    Slide {
        Rectangle { anchors.fill: parent; color: "#0b1220" }
        Text {
            anchors.centerIn: parent
            width: parent.width * 0.8
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
            color: "#e8f1ff"; font.pixelSize: 20
            text: "<b>Sin miedo a las actualizaciones</b><br/><br/>Con Btrfs y Snapper, el sistema guarda copias automáticas y puedes volver atrás desde el menú de arranque."
        }
    }

    function onActivate() { presentation.currentSlide = 0; }
    function onLeave() { }
}
