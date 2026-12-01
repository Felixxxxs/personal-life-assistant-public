---
name: wochen-review
description: Baut 00_cockpit/dashboard.md neu auf, mit Fristen, Aufgaben, Warten auf, nächsten Projektschritten, ablaufenden Ausweisen und Kündigungsfristen. Use when {{NAME}} fragt "was steht an", "Wochenreview", "was muss ich diese Woche erledigen", "was habe ich vergessen", oder zu Wochenbeginn.
---

# Wochen-Review

Quellen, nur diese, nichts bulk-lesen:

1. `00_cockpit/dashboard.md`: aktueller Stand, Warten auf
2. `00_cockpit/fristen-kalender.md`: Einträge der nächsten 90 Tage
3. `00_cockpit/inbox/`: unverarbeitete Dateien zählen (ausser `README.md`), bei mehr als null als Aufgabe "Posteingang verarbeiten"
4. `04_versicherungen/policen-uebersicht.md`: Kündigungsfristen in den nächsten 90 Tagen
5. `01_profil/stammdaten.md`: Ausweise, die in den nächsten 6 Monaten ablaufen
6. Projekt-READMEs: `06_besitz/*/projekte/*/README.md` und `07_projekte/*/README.md`, nur die Abschnitte "Nächste Schritte" und Status
7. `05_gesundheit/uebersicht.md`: fällige Vorsorgetermine, offene Rückforderungen älter als 30 Tage

## Vorgehen

- Jede Position relativ zu heute einem Bucket zuordnen: 🔴 heute oder überfällig · 🟡 diese Woche · 📅 nächste 14 Tage · 🗓️ Ausblick bis 90 Tage. Überfälliges immer nach 🔴.
- Jede Position nennt ihre Quelle (Pfad), damit {{NAME}} nachschlagen kann.
- Warten auf: Einträge ohne Reaktion seit mehr als 14 Tagen als Nachfass-Aufgabe nach 🟡.
- Positionen, die erledigt scheinen, aber nicht bestätigt sind: mit "(erledigt?)" markieren statt löschen.
- Dashboard vollständig überschreiben, Kopfzeile `Stand: YYYY-MM-DD`.

## Antwort an {{NAME}}

Höchstens 10 Zeilen: 🔴 und 🟡 vollständig, die übrigen Buckets als Anzahl, dazu eine Empfehlung, womit die Woche starten sollte.
