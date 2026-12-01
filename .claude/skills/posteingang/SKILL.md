---
name: posteingang
description: Verarbeitet eingegangene Post und Dokumente (Briefe, Rechnungen, Bescheide, Mahnungen, Policen, E-Mails, Scans, Fotos) aus 00_cockpit/inbox/ oder ein Schreiben, das {{NAME}} beschreibt oder einfügt. Use when {{NAME}} sagt "ich habe einen Brief bekommen", "schau in die Inbox", "was ist das für ein Schreiben", "Post verarbeiten", oder eine Datei in die Inbox legt. Fasst zusammen, legt ab, loggt, zieht Fristen ins Dashboard und entwirft bei Bedarf eine Antwort.
---

# Posteingang verarbeiten

Input: `$ARGUMENTS` (optional: Dateipfad, eingefügter Text oder Beschreibung). Ohne Argument: alle Dateien in `00_cockpit/inbox/` ausser `README.md`.

Pro Dokument:

1. **Lesen** (PDF, Bild, Text) und bestimmen: Absender, Art (Rechnung, Bescheid, Mahnung, Police, Vertrag, Info, Werbung), Datum des Schreibens, Bereich (`02` bis `07` oder ein Objekt in `06_besitz/`), Beträge, Fristen, verlangte Handlung.
2. **Werbung und reine Info ohne Handlungsbedarf:** nicht ablegen, als Kandidat zum Löschen melden. Nie selbst löschen.
3. **Ablegen:** verschieben nach `{bereich}/dokumente/YYYY-MM-DD-{absender}-{thema}.{ext}`. Datum = Datum des Schreibens. Ordner bei Bedarf anlegen. Steuerdokumente in den Steuerjahr-Ordner (`03_finanzen/steuern/{land}/{steuerjahr}/dokumente/`).
4. **Loggen:** Zeile in `{bereich}/korrespondenz-log.md` mit Richtung "ein". Fehlt das Log, aus `_vorlagen/korrespondenz-log.md` anlegen.
5. **Stammdaten nachführen**, wenn das Dokument sie ändert: Police nach `04_versicherungen/policen-uebersicht.md`, neuer Ausweis nach `01_profil/stammdaten.md`, neue Kontaktperson nach `01_profil/kontakte.md` oder `02_verwaltung/behoerden.md`, Objektdaten nach `06_besitz/{objekt}/objekt.md`. Datenschutzregeln aus `CLAUDE.md` gelten: Identifikationsnummern nur gekürzt.
6. **Fristen und Aufgaben ins Dashboard** (`00_cockpit/dashboard.md`), mit Quelle (Pfad zum Dokument). Zahlungen als "bezahlen bis YYYY-MM-DD, Betrag". Jährlich wiederkehrende Fristen auch in `00_cockpit/fristen-kalender.md`.
7. **Antwort nötig:** Entwurf in `{bereich}/entwuerfe/` nach `_vorlagen/brief.md`, in der Sprache des Absenders. Bei fremdsprachigen Schreiben deutsche Übersetzung des Eingangs und des Entwurfs beifügen.

Unklarer Bereich: die beste Zuordnung wählen und in der Antwort nennen.

## Antwort an {{NAME}}

Pro Dokument eine Zeile: wer, was, bis wann, was erledigt wurde. Danach offene Entscheidungen und Löschkandidaten. Bei fremdsprachigen Schreiben eine kurze deutsche Zusammenfassung des Inhalts.
