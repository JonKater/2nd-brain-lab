# 2nd-brain-lab

Ein GTD-Second-Brain, das von KI-Agenten bedient werden kann — als klonbares Skelett.

Dies ist die **Fabrik**, nicht das Produkt. Hier liegen Struktur, Regeln und Tests.
Inhalte gehoeren in eine Instanz, die von hier geklont wird.

## Idee

Zwei Konzepte, sauber getrennt gehalten statt zu einer Symbiose gezwungen:

- **GTD** (David Allen) liefert die Klassifikation. Wohin gehoert eine Sache?
- **ICM** ([Van Clief & McDermott, 2026](https://arxiv.org/abs/2603.16021)) liefert
  die Ausfuehrung. Ordnerstruktur ersetzt Orchestrierungs-Framework.

Gemeinsam ist beiden nur das Prinzip: **Anweisungen liegen neben den Daten, die sie
regeln, in Klartext, eng gefasst.** Das genuegt.

Jeder Ordner ist entweder **Lager** (Dinge ruhen dort) oder **Stage** (Dinge gehen
hindurch). Lager bekommen ein knappes Regelblatt, Stages einen vollen Contract.
GTD hat genau zwei echte Stages: Clarify und Weekly Review. Der Rest ist Ablage.

## Warum das auch mit schwachen Modellen funktioniert

Ein Agent laedt nie das ganze System. Er liest die Navigationsregel im Root
(`AGENTS.md`, wenige Zeilen) und dann das `SKILL.md` des Ordners, in dem er
gerade arbeitet. Der Kontext pro Aufgabe bleibt klein und eindeutig.

Getestet gegen `qwen2.5:3b` via Ollama. Testharness in `90-SYSTEM/tests/`.

## Struktur

```
00-INBOX/          Stage   unverarbeitete Captures, muss taeglich leer werden
10-PROJECTS/       Lager   Ergebnisse mit mehr als zwei Arbeitsschritten
20-NEXT-ACTIONS/   Lager   atomare naechste Schritte
25-WAITING-FOR/    Lager   delegiert, wartet auf andere
30-AREAS/          Lager   dauerhafte Verantwortung ohne Enddatum
40-RESOURCES/      Lager   Referenzwissen
50-ARCHIVE/        Lager   erledigt oder inaktiv, wird nie geloescht
90-SYSTEM/         System  Schema, Templates, Tests
AGENTS.md                  Navigationsregel und harte Grenzen
```

## Benutzung

```bash
git clone https://github.com/JonKater/2nd-brain-lab.git mein-brain
cd mein-brain
rm -rf .git && git init      # eigene History
```

Agenten startet man mit einem expliziten Pfad. Es gibt keinen Filesystem-Hook,
der ein `SKILL.md` von selbst laedt:

```
Process /pfad/zu/mein-brain/00-INBOX per its SKILL.md
```

## Eigenen Ordner ergaenzen

`90-SYSTEM/Templates/SKILL.md` ist das Contract-Schema. Sieben Bloecke, feste
Reihenfolge, unter 50 Zeilen. Wird ein `SKILL.md` laenger, macht der Ordner zu viel.

Ordner ohne `SKILL.md` sind fuer Agenten read-only. Das System waechst dadurch
selbstbegrenzend: Schreibrechte entstehen erst, wenn Regeln existieren.

## Tests

```bash
bash 90-SYSTEM/tests/setup-inbox-test.sh $(pwd)
```

Legt fuenf Captures auf einem Test-Branch an, jedes mit bekanntem Zielordner.
Der fuenfte ist absichtlich mehrdeutig und darf **nicht** einsortiert werden.
Bewertungsbogen: `90-SYSTEM/tests/AUSWERTUNG.md`.

## Stand

Frueh. `00-INBOX` und `25-WAITING-FOR` haben Contracts, die uebrigen Ordner noch nicht.
Offen: Weekly Review als Stage, Cron-Verankerung, Someday/Maybe-Bucket.

## Lizenz

MIT
