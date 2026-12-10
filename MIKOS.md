# MikOS-Fassung

Dieser Branch (`mikos`) ist eine geänderte Fassung von [uiriansan/SilentSDDM](https://github.com/uiriansan/SilentSDDM) für
[MikOS](https://github.com/erebus04/mikos). Daraus wird das Paket `mikos-sddm` gebaut.

*This branch is a modified version of [uiriansan/SilentSDDM](https://github.com/uiriansan/SilentSDDM), changed for the MikOS project.
Changes are listed below with their dates; the license is unchanged.*

## Lizenz

GPL-3.0, wie das Original. Der Stil der Bildschirmtastatur stammt von Qt (The Qt Company, GPL-3.0-only), die mitgelieferten Schriften „Red Hat“ stehen unter der SIL Open Font License (`fonts/OFL.txt`). Urheber des Originals und alle bisherigen Hinweise bleiben unverändert
erhalten; siehe `LICENSE`.

## Änderungen gegenüber dem Original

Stand des Originals, auf dem dieser Branch aufsetzt: Commit `d179078e`.

- 08.12.2026 – Eigenes Preset `configs/mikos.conf` mit eigenem Hintergrund `backgrounds/mikos.png` (Arbeit des MikOS-Projekts) und Akzent in Eisblau; `metadata.desktop` wählt dieses Preset.
- 08.12.2026 – Hilfetexte der Schaltflächen und Meldungen auf Deutsch.
- 08.12.2026 – Der Videohintergrund wird nur geladen, wenn ein Preset ihn braucht (neue Datei `components/BackgroundVideo.qml`); das verkürzt die Ladezeit.
- 10.12.2026 – Hintergründe dürfen mit absolutem Pfad angegeben werden (für den vom Benutzer gewählten Hintergrund, den `mikos-sddm` in `configs/mikos.conf.user` einträgt); lässt sich ein Bild nicht laden, ist der Ersatz `backgrounds/mikos.png` statt `default.jpg`.

Jede Änderung ist ein eigener Commit mit „MikOS:“ am Anfang:
`git log --oneline d179078e..mikos`

## Was das MikOS-Paket nicht enthält

Das Original bringt Hintergrundbilder und -videos mit, die von Wallpaper-Seiten stammen (siehe
„Acknowledgements“ im `README.md`). Das Paket `mikos-sddm` liefert davon nichts aus: Es enthält
nur den eigenen Hintergrund `mikos.png`, und die Presets, die die fremden Bilder brauchen
(`default`, `default-left`, `default-right`, `ken`, `rei`, `silvia`), fehlen dort ebenso wie der
Ordner `docs` mit den Vorschaubildern.
