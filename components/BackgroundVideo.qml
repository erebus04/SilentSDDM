import QtQuick
import QtMultimedia

// Videohintergrund. Liegt in einer eigenen Datei und wird von Main.qml nur geladen, wenn
// der eingestellte Hintergrund wirklich ein Video ist: Schon das Anlegen eines Video-Elements
// startet die Multimedia-Unterstuetzung (FFmpeg, Audiogeraete) und kostet beim Start Zeit.
Video {
    id: backgroundVideo

    property string fillModeName: "fill"
    signal failed

    autoPlay: false
    loops: MediaPlayer.Infinite
    muted: true
    fillMode: {
        if (fillModeName === "stretch") {
            return VideoOutput.Stretch;
        } else if (fillModeName === "fit") {
            return VideoOutput.PreserveAspectFit;
        } else {
            return VideoOutput.PreserveAspectCrop;
        }
    }

    onSourceChanged: {
        if (source && source.toString().length > 0) {
            Qt.callLater(backgroundVideo.play);
        }
    }
    onErrorOccurred: function (error) {
        if (error !== MediaPlayer.NoError)
            backgroundVideo.failed();
    }
    Component.onDestruction: {
        backgroundVideo.stop();
        backgroundVideo.source = "";
    }
}
