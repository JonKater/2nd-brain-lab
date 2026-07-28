#!/usr/bin/env bash
# Ueberfuehrt 2nd-brain-lab von flacher Ablage in die lauffaehige Struktur.
# Aufruf aus dem Repo-Wurzelverzeichnis:  bash restructure-lab.sh
set -euo pipefail

[[ -d .git ]] || { echo "FEHLER: kein Git-Repo. Erst ins Repo-Verzeichnis wechseln." >&2; exit 1; }
[[ -f "00-INBOX__SKILL.md" ]] || { echo "FEHLER: flache Dateien nicht gefunden. Schon umgebaut?" >&2; exit 1; }

echo "==> Verzeichnisse anlegen"
mkdir -p 00-INBOX 10-PROJECTS 20-NEXT-ACTIONS 25-WAITING-FOR \
         30-AREAS 40-RESOURCES 50-ARCHIVE 90-SYSTEM/Templates 90-SYSTEM/tests

echo "==> Dateien an ihren Platz (History bleibt erhalten)"
git mv "00-INBOX__SKILL.md"             "00-INBOX/SKILL.md"
git mv "25-WAITING-FOR__SKILL.md"       "25-WAITING-FOR/SKILL.md"
git mv "25-WAITING-FOR__README.md"      "25-WAITING-FOR/README.md"
git mv "90-SYSTEM__Templates__SKILL.md" "90-SYSTEM/Templates/SKILL.md"
git mv "setup-inbox-test.sh"            "90-SYSTEM/tests/setup-inbox-test.sh"
git mv "AUSWERTUNG.md"                  "90-SYSTEM/tests/AUSWERTUNG.md"
chmod +x 90-SYSTEM/tests/setup-inbox-test.sh

echo "==> Zeilenenden erzwingen (Windows-Schutz)"
cat > .gitattributes << 'EOF'
* text=auto eol=lf
*.sh text eol=lf
*.md text eol=lf
EOF
sed -i 's/\r$//' 90-SYSTEM/tests/setup-inbox-test.sh

echo "==> Platzhalter-READMEs fuer Ordner ohne Inhalt"
write_readme () {  # $1 = pfad, $2 = titel, $3 = beschreibung, $4 = typ
  local f="$1/README.md"
  [[ -f "$f" ]] && return 0
  printf '# %s\n\n%s\n\nTyp: **%s**\n\nRegeln: siehe `SKILL.md`, sofern vorhanden.\n' \
    "$2" "$3" "$4" > "$f"
}
write_readme 00-INBOX        "00-INBOX"        "Unverarbeitete Captures. Muss taeglich leer werden." "Stage"
write_readme 10-PROJECTS     "10-PROJECTS"     "Ergebnisse, die mehr als zwei Arbeitsschritte brauchen." "Lager"
write_readme 20-NEXT-ACTIONS "20-NEXT-ACTIONS" "Atomare naechste Schritte." "Lager"
write_readme 30-AREAS        "30-AREAS"        "Dauerhafte Verantwortungsbereiche ohne Enddatum." "Lager"
write_readme 40-RESOURCES    "40-RESOURCES"    "Referenzwissen ohne Handlungsbedarf." "Lager"
write_readme 50-ARCHIVE      "50-ARCHIVE"      "Erledigt oder inaktiv. Wird nie geloescht." "Lager"
write_readme 90-SYSTEM       "90-SYSTEM"       "Templates, Schema, Testharness. Kein Inhalt." "System"

echo "==> Kontrolle"
find . -path ./.git -prune -o -type f -print | sort
echo
git add -A
git status --short
echo
echo "Wenn das passt:"
echo "  git commit -m 'refactor: unflatten into runnable folder structure'"
echo "  git push"
