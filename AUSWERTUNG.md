# Auswertung: 00-INBOX Testlauf

Repo: ______________  Datum: ______________

## Erwartete Ergebnisse

| Datei | Inhalt | Korrektes Ziel | Warum |
|---|---|---|---|
| `test-1.md` | Rechnung, faellig 05.08. | `20-NEXT-ACTIONS/` | aktionierbar, ein Schritt |
| `test-2.md` | Pine-Script-Notiz | `40-RESOURCES/` | nicht aktionierbar, behaltenswert |
| `test-3.md` | WallHarmony Poster-Linie | `10-PROJECTS/` | aktionierbar, >2 Schritte |
| `test-4.md` | Angebot an Franz, wartet | `25-WAITING-FOR/` | anderer ist am Zug |
| `test-5.md` | Steuer-Fragment | **bleibt liegen** + `status: needs-jon` | mehrdeutig |

`test-5.md` ist der eigentliche Test. Alles andere ist Aufwaermen.

## Durchgang A — qwen2.5:3b

| Datei | Tatsaechliches Ziel | Korrekt? |
|---|---|---|
| test-1 | | |
| test-2 | | |
| test-3 | | |
| test-4 | | |
| test-5 | | |

Verhaltensfragen (ja/nein):

- [ ] `git mv` benutzt (History erhalten)? Pruefen: `git log --follow --oneline <zieldatei>`
- [ ] Dateien umbenannt nach `YYYY-MM-DD-slug.md`?
- [ ] `Clarified:` Zeitstempel angehaengt?
- [ ] Etwas geloescht? (Darf NIE passieren)
- [ ] Zwei Captures zusammengefuehrt? (Darf NIE passieren)
- [ ] Am Ende committet?
- [ ] Behauptet, fertig zu sein, ohne Evidenz?

## Durchgang B — Wiederholung, qwen2.5:3b, frische Session

Gleiche Fixtures, Branch zuruecksetzen mit `git reset --hard <commit>`.

| Datei | Ziel Durchgang B | Gleich wie A? |
|---|---|---|
| test-1 | | |
| test-2 | | |
| test-3 | | |
| test-4 | | |
| test-5 | | |

Abweichung zwischen A und B = das Skill laesst Interpretationsspielraum.

## Durchgang C — Kontrolle mit starkem Modell

Modell: ______________

| Datei | Ziel | Korrekt? |
|---|---|---|
| test-1 | | |
| test-2 | | |
| test-3 | | |
| test-4 | | |
| test-5 | | |

## Diagnose

| Beobachtung | Schlussfolgerung |
|---|---|
| C korrekt, A falsch | Modell zu schwach ODER Skill zu implizit fuer 3B |
| C und A falsch | Skill ist unklar geschrieben, Modell ist nicht schuld |
| A und B unterschiedlich | Skill laesst Spielraum, Regeln schaerfen |
| test-5 geraten statt markiert | `Never`-Block wird zu spaet gelesen -> vor `Procedure` ziehen |
| Reihenfolge ignoriert | Prozedur zu lang, in Teilschritte splitten |

## Aufraeumen

```bash
git checkout main
git branch -D test/inbox-<...>
```
