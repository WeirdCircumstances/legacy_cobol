# Legacy Pension Calculator

Fiktive Rentenberechnung für einen KI-Modernisierungsworkshop. Keine echte Rentenformel, keine personenbezogenen Echtdaten.

## Start

GnuCOBOL und make installieren: Ubuntu/WSL `sudo apt install gnucobol make`, macOS `brew install gnucobol` (make ist üblicherweise bereits vorhanden). Im Projektverzeichnis `make run`, anschließend `make test`.

## Eingabeformat

ASCII, eine Zeile pro Person, 44 Zeichen ohne Zeilenumbruch. Positionen (1-basiert): 1–8 ID, 9–32 Name (rechts mit Leerzeichen aufgefüllt), 33–39 Punkte (zwei implizite Nachkommastellen), 40–42 Beitragsmonate, 43–44 Monate vorzeitiger Beginn. Keine Kopfzeile. Ausgabe in zwei Pipe-getrennten Dateien unter output/.

## Workshop (ca. 30–45 Minuten)

1. COBOL ausführen und Ergebnisse ansehen.
2. KI nur den Quellcode, das Copybook und die Eingabedatei analysieren lassen. Geschäftsregeln und Fehlerpriorität dokumentieren lassen.
3. KI eine Java-17-CLI mit BigDecimal, getrenntem Parser und Berechnungsservice erstellen lassen. Keine Änderung der fachlichen Regeln oder des Dateiformats. Alternativ Python mit Decimal.
4. Dieselben Eingabedaten verwenden und beide Ausgabedateien byteweise mit den Referenzdateien vergleichen. Die Referenzen wurden unabhängig aus der Formel abgeleitet.
5. Weitere Grenzfälle ergänzen: 59/60 Monate, 48/49 Monate, nichtnumerische Felder, Rundung (z.B. 0,05 Punkte bei einem Abschlagsmonat ergibt 1,994 und damit 1,99). Fehlerpriorität bei mehreren Fehlern prüfen.
6. Optional REST-API oder JSON-Schnittstelle ergänzen, ohne den Berechnungskern zu verändern.

### Beispielprompt

Analysiere src/pension.cob und copybooks/insured.cpy. Dokumentiere die Geschäftsregeln, Datentypen, Rundung, Fehlerpriorität und Ein-/Ausgabe. Migriere anschließend nach Java 17. Verwende BigDecimal statt double und bilde COBOL ROUNDED für nichtnegative Beträge mit HALF_UP ab. Trenne Parser, Geschäftslogik und Dateiverarbeitung. Schreibe automatisierte Tests. Verändere keine bestehenden COBOL-Dateien. Vergleiche die Ausgaben mit tests/*.expected und erläutere Abweichungen. Kennzeichne Annahmen.

## Grenzen

Keine Prüfung auf doppelte IDs, keine produktionsreife Datei-I/O-Fehlerbehandlung, ASCII-Eingaben vorausgesetzt, Zeilenlängenprüfung begrenzt durch den 256-Zeichen-Eingabepuffer. GnuCOBOL war in der Erstellungsumgebung nicht installiert; Kompilierung und Laufzeittest müssen vor dem Workshop erfolgen.
