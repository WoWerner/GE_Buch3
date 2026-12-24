# Buchhaltungsprogramm der SELK

Dieses Projekt ist das Buchhaltungsprogramm der SELK. Es wurde für Windows 11 entwickelt und setzt auf freie, plattformunabhängige Komponenten.

## Voraussetzungen

| Komponente | Version / Hinweis | Zweck |
| --- | --- | --- |
| [Lazarus](https://www.lazarus-ide.org/) | 4.8 | Entwicklungsumgebung für Free Pascal |
| [ZeosLib](https://sourceforge.net/projects/zeoslib/) | 8.0 | Datenbankzugriff |
| [SQLite](https://sqlite.org/) | 3.54.1 | Eingebettete SQL-Datenbank |
| [Synapse](https://github.com/geby/synapse) | 41.0 | Netzwerkkommunikation |
| [7-Zip](https://sourceforge.net/projects/sevenzip/files/7-Zip/21.07/) | 21.07 | Komprimierung und Dekomprimierung über die 7-Zip-DLL |
| [OpenSSL](https://www.ghisler.com/openssl/) | 3.6.0.0, x64 | HTTPS-Zugriffe über die OpenSSL-Bibliotheken |
| [delphi-markdown](https://github.com/grahamegrieve/delphi-markdown) | Quellcode | Umwandlung von Markdown in HTML |

## Installation

1. Lazarus 4.8 installieren.
2. ZeosLib 8.0 herunterladen und das Design-Time-Paket in Lazarus installieren (`ZComponentDesign`, je nach Paketversion).
3. Die Synapse-Units und den Ordner `source` von delphi-markdown in den Unit-Suchpfad des Projekts aufnehmen.
4. Die benötigten DLLs für die Zielarchitektur bereitstellen. Zur Laufzeit können sie im Verzeichnis der ausführbaren Datei abgelegt werden.

Zu den Laufzeitbibliotheken gehören SQLite, die 7-Zip-DLL sowie `libcrypto-3-x64.dll` und `libssl-3-x64.dll`.

## Projekt bauen

1. Das Lazarus-Projekt öffnen.
2. Die installierten Pakete und Unit-Suchpfade prüfen.
3. Das Projekt für Windows x64 kompilieren.

## Hinweise

- Für den Datenbankzugriff über Zeos muss der passende Treiber verfügbar sein.
- Die Architektur der DLLs muss zur Architektur der Anwendung passen.

## Lizenzen

Für die Drittanbieter-Komponenten gelten die folgenden Bedingungen. Maßgeblich sind die Lizenzdateien der tatsächlich verwendeten Versionen.

| Komponente | Lizenz | Quelle |
| --- | --- | --- |
| Lazarus | IDE unter GPL; LCL unter modifizierter LGPL mit Ausnahme für statisches Linken. Zusatzpakete können abweichen. | [Lazarus FAQ](https://wiki.freepascal.org/Lazarus_FAQ) |
| Free Pascal | Compiler unter GPL; Laufzeitbibliothek unter modifizierter LGPL mit Link-Ausnahme. | [FPC-Lizenzübersicht](https://wiki.freepascal.org/Licensing) |
| ZeosLib | LGPL 2.1 mit Link-Ausnahme | [ZeosLib-Quellcode](https://github.com/frones/ZeosLib) |
| SQLite | Public Domain für den SQLite-Kern | [SQLite Copyright](https://sqlite.org/copyright.html) |
| Synapse | BSD-artige Lizenz mit drei Bedingungen | [Synapse-Lizenztext](https://github.com/geby/synapse#bsd-style-license) |
| 7-Zip | Überwiegend LGPL 2.1 oder neuer; Teile der 7z.dll unter BSD 2/3-Clause bzw. LGPL mit unRAR-Einschränkung | [7-Zip-Lizenz](https://www.7-zip.org/license.txt) |
| OpenSSL 3.x | Apache License 2.0 | [OpenSSL-Lizenz](https://www.openssl.org/source/license.html) |
| delphi-markdown | BSD-3-Clause | [Projektlizenz](https://github.com/grahamegrieve/delphi-markdown/blob/master/LICENSE) |

Bei der Weitergabe der Anwendung die jeweils erforderlichen Copyright- und Lizenzhinweise beilegen. Für mitgelieferte LGPL-Bibliotheken auch die jeweiligen Anforderungen zur Bereitstellung des Bibliotheksquellcodes beachten. Die Lizenzdatei der verwendeten 7-Zip-Version mitliefern und auf [7-Zip](https://www.7-zip.org/) verweisen.
