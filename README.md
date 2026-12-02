# playground

## Fluency – Live-Übersetzer für Android, vollständig offline

- **App installieren**: [`dist/Fluency-1.9.0.apk`](dist/Fluency-1.9.0.apk).
  - **Neu in 1.9.0: Untertitel auf der Brille** Even Realities G2 (über die Uhr-App G2 Watch, Ton vom
    Mikrofon der Uhr oder des Handys). Optionen → „Brille (G2 Watch)“; die Gegenstücke G2 Watch (ab
    0.10.0) und G2 Handy liegen im Repo MADTreasures/ER-G2-custom, siehe
    [`fluency/README.md`](fluency/README.md), Funktion 9.
  - **Ab 1.9.0 mit neuem Signierschlüssel**: Über 1.8.0 und älter lässt sie sich nicht als Update
    installieren. Fluency einmal deinstallieren (eigene Wortlisten vorher exportieren), 1.9.0
    installieren und die Modelle neu laden.
  - Die Übersetzung läuft wie in 1.2.0, die Änderungen von 1.3.0 bis 1.6.0 an der Übersetzung sind
    zurückgenommen.
  - **Doppeldeutige Wörter ersetzen**: Unter einer Übersetzung erscheinen Knöpfe wie
    „news → messages“. Finger drauf markiert das Wort in der Übersetzung, Loslassen ersetzt es.
  - **Wortlisten nach Sprachpaar** in den Optionen: Sprache der Übersetzung (eine Datei pro Sprache)
    → Sprache des Originals → Seite mit allen Doppeldeutungen, z. B. Deutsch → Englisch
    „Bank: bench ↔ bank“. Favoriten (Stern) stehen oben. Vorbefüllt für sechs Sprachen, alles
    lässt sich ergänzen und bearbeiten.
  - Wieder drin: die **schnellere Schweizerdeutsch-Erkennung** aus 1.3.0.
- **Projekt für Android Studio**: [`dist/Fluency-AndroidStudio-1.9.0.zip`](dist/Fluency-AndroidStudio-1.9.0.zip)
  (entpacken → in Android Studio öffnen → Run). Alternativ funktioniert auch „Code → Download ZIP“
  dieses Repos; dann den Ordner `fluency` öffnen.
- Beschreibung, Modelle, Build und Tests: [`fluency/README.md`](fluency/README.md)

llama.cpp (CPU + Adreno-GPU + Hexagon-NPU) + sherpa-onnx + whisper.cpp · Hy-MT2-1.8B / MiLMMT-46 / Parakeet-TDT-0.6B-v3 / Whisper.
