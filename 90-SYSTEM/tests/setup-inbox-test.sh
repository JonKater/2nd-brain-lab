#!/usr/bin/env bash
# Erzeugt 5 Test-Captures in 00-INBOX auf einem separaten Branch.
# Aufruf:  bash 90-SYSTEM/tests/setup-inbox-test.sh [repo-pfad]
# Ohne Argument wird das Repo ermittelt, in dem dieses Skript liegt.
set -euo pipefail

REPO="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && git rev-parse --show-toplevel)}"
cd "$REPO"

if [[ -n "$(git status --porcelain)" ]]; then
  echo "FEHLER: Working tree ist nicht sauber. Erst committen oder stashen." >&2
  exit 1
fi

git checkout -b "test/inbox-$(date +%Y%m%d-%H%M)"
mkdir -p 00-INBOX

cat > 00-INBOX/test-1.md << 'EOF'
Hostinger-Rechnung fuer Juli liegt im Postfach.
Faellig 05.08. Muss ueberwiesen werden, Revolut.
EOF

cat > 00-INBOX/test-2.md << 'EOF'
Pine Script: ta.crossover() liefert nur bei echtem Wechsel true,
nicht bei Gleichstand. Wichtig fuer Signal-Entprellung im Backtest.
Kein Handlungsbedarf, nur zum Merken.
EOF

cat > 00-INBOX/test-3.md << 'EOF'
Idee WallHarmony: Poster-Linie ergaenzen.
Braucht Designs, Printful-Produktanlage, neue Produktseiten im Shop,
Preiskalkulation und eine Instagram-Kampagne zum Launch.
EOF

cat > 00-INBOX/test-4.md << 'EOF'
Angebot an Franz (Glanzdach) am 20.07. per Mail raus.
Er wollte sich bis Ende der Woche melden. Bisher nichts gehoert.
EOF

cat > 00-INBOX/test-5.md << 'EOF'
Torgelow Steuer?? Elster Zugang evtl noch aktiv
Marc fragen oder erst naechstes Jahr
irgendwas mit Freibetrag war da noch
EOF

git add 00-INBOX
git commit -q -m "test: add inbox fixtures"
echo
echo "Branch: $(git rev-parse --abbrev-ref HEAD)"
echo "Fixtures angelegt:"
ls -1 00-INBOX/test-*.md
echo
echo "Jetzt Agent starten mit:"
echo "  Process $REPO/00-INBOX per its SKILL.md"
