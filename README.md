# Personal Life Assistant

**Ein Ordner aus Markdown-Dateien, mit dem Claude dein Privatleben wie ein Family Office führt.**

> In English: a folder structure and [Claude Code](https://claude.com/claude-code) setup for running your private paperwork: authorities, taxes, pensions, insurance, health, property and personal projects. The files are in German and built around the Swiss system. This repository is a template and contains no personal data.

`personal-life-assistant` ist eine Vorlage für [Claude Code](https://claude.com/claude-code). Sie gibt Claude ein dauerhaftes, geordnetes Gedächtnis für alles Private: Behörden, Steuern, Vorsorge, Versicherungen, Gesundheit, Besitz und persönliche Projekte.

Es ist keine App. Es ist ein Ordner mit Markdown-Dateien. Dokumente pflegen ist die Arbeit, und Claude übernimmt den grössten Teil davon: ordnen, erinnern, Fristen überwachen, Briefe entwerfen, recherchieren.

> Stand: **v0.1.0, Struktur, Vorlagen, Stilprüfung und zwei Abläufe.** Die Vorlage ist das Abbild eines Systems, das im Alltag läuft. Sie wächst Schritt für Schritt, siehe [CHANGELOG.md](CHANGELOG.md).

## Wozu

Privates Papier ist verstreut: ein Bescheid hier, eine Police dort, eine Frist im Kopf. Ein Chat hilft bei einer Frage und vergisst danach alles. Dieser Ordner dreht das um. Jedes Schreiben wird abgelegt und geloggt, jede Frist landet im Dashboard, jedes Projekt hat genau eine Datei, in der Ziel, Stand und nächste Schritte stehen. Claude liest nur, was es für die Aufgabe braucht, und findet es, weil alles einen festen Platz hat.

## Schnellstart

1. Auf GitHub **Use this template** klicken und ein **privates** Repository anlegen. Oder ohne Git: als ZIP herunterladen und in einen Ordner legen. Deine privaten Daten gehören nie in ein öffentliches Repository.
2. Claude Code im Ordner öffnen.
3. Sagen: "Richte das Family Office für mich ein." Claude fragt nach Vorname, Wohnort und Haushalt und ersetzt die Platzhalter in den Dateien.
4. Den ersten Brief als Scan oder Foto in `00_cockpit/inbox/` legen und `/posteingang` aufrufen.

Voraussetzung: Claude Code und `bash` für die Stilprüfung (unter Windows über WSL oder Git Bash).

## So nutzt du es

| Du willst | Dann |
|---|---|
| Einen Brief, eine Rechnung, einen Bescheid erledigen | Scan oder Foto in `00_cockpit/inbox/` legen, dann `/posteingang` |
| Wissen, was ansteht | `/wochen-review` oder einfach "Was steht an?" |
| Einer Behörde schreiben | Sagen, an wen und worum es geht. Der Entwurf landet im passenden `entwuerfe/` |
| Ein Projekt durchdenken | "Neues Projekt: ..." oder im bestehenden Projektordner weiterarbeiten |
| Dir eine Frist merken | Einfach sagen. Sie landet im Dashboard |

## Struktur

```
CLAUDE.md            Regeln für Claude: Ordnerkarte, Konventionen, Datenschutz, Arbeitsabläufe
00_cockpit/          Dashboard, Fristen-Kalender, Inbox
01_profil/           Stammdaten, Kontakte, wo welche Originale liegen
02_verwaltung/       Behörden, Bürokratie, Briefe
03_finanzen/         Vermögen, Vorsorge, Steuern pro Land und Steuerjahr
04_versicherungen/   Policen, Kündigungsfristen, Schadenfälle
05_gesundheit/       Ärzte, Vorsorgetermine, Rückforderungen
06_besitz/           ein Ordner pro Objekt, mit Logbuch, Kosten und Projekten
07_projekte/         persönliche Projekte ohne Objektbezug
08_wissen/           wiederverwendbares Wissen aus Recherchen
_vorlagen/           Projekt, Brief, Korrespondenz-Log, Objekt
_archiv/             Erledigtes
.claude/             Stilprüfung als Hook, Skills für Posteingang und Wochen-Review
```

## Wie die Teile zusammenspielen

| Teil | Wo | Wofür |
|---|---|---|
| Regeln | `CLAUDE.md` | Immer geladen: Ordnerkarte, Konventionen, Datenschutz, Abläufe. Verweise statt Wiederholungen |
| Dashboard | `00_cockpit/dashboard.md` | Die eine Liste: heute, diese Woche, 14 Tage, 90 Tage, Warten auf. Jede Position nennt ihre Quelle |
| Wasserfall | Regel in `CLAUDE.md` | Ändert sich eine Frist, ein Status oder ein nächster Schritt, stimmt das Dashboard im selben Zug |
| Korrespondenz | `dokumente/`, `entwuerfe/`, `korrespondenz-log.md` | Jedes Schreiben hat ein Original, einen Entwurf als Datei und eine Zeile im Log |
| Projekte | `README.md` pro Projektordner | Einzige Quelle für Ziel, Status, nächste Schritte und Entscheidungen mit Datum |
| Wissen | `08_wissen/` | Was über ein Projekt hinaus gilt, mit Stand-Datum und Quellen |
| Stilprüfung | `.claude/hooks/style-lint.sh` | Prüft jede Markdown-Datei nach dem Schreiben: Satzzeichen und Dateinamen mit Datum |

## Datenschutz

Der Ordner hält sehr persönliche Daten. Die Regeln dafür stehen in `CLAUDE.md`, Abschnitt "Datenschutz":

| Regel | Was sie bewirkt |
|---|---|
| Keine Geheimnisse | Passwörter, PINs, TANs und volle Kartennummern werden nie gespeichert |
| Gekürzte Nummern | Ausweis-, Steuer-, Sozialversicherungs- und Kontonummern nur mit den letzten vier Stellen, dazu der Ort des Originals |
| Vermögen ohne Beträge | Anlagen nur in Prozent, Guthaben und Kontostände ohne Betrag |
| Gesundheit knapp | Termine und Rückforderungen, keine Diagnosen |
| Platzhalter in Briefen | Volle Nummern setzt du selbst vor dem Versand ein |

Das sind Regeln für Claude, keine technische Sperre. Was im Ordner liegt, kann Claude lesen und wird beim Arbeiten an das Modell gesendet. Lege den Ordner nur dort ab, wo du deinen Unterlagen auch sonst vertraust, und halte ein Repository mit deinen Daten immer privat.

## Für ein anderes Land anpassen

Die Vorlage ist nach Schweizer System angelegt: AHV, Pensionskasse, Säule 3a, Krankenkasse. Die Struktur gilt überall. Anzupassen sind die Begriffe in `01_profil/`, `02_verwaltung/behoerden.md`, `03_finanzen/`, `04_versicherungen/policen-uebersicht.md` und `00_cockpit/fristen-kalender.md`. Claude kann das beim Einrichten übernehmen.

## Maintainer

- **Felix Zeeb** ([@Felixxxxs](https://github.com/Felixxxxs))

## Lizenz

[MIT](LICENSE). Nutzen, kopieren, anpassen, weitergeben.
