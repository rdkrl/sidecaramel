#!/bin/bash
# SessionStart-Hook: warnt nur in Cloud-Checkouts (Linux).
# Auf den lokalen Macs (Darwin) still — Exit 0, keine Ausgabe.
# Eigener Hook-Eintrag neben session_start.sh, damit jede
# Hook-Ausgabe fuer sich sauberes JSON bleibt.
[ "$(uname -s)" = "Darwin" ] && exit 0
cat <<'CLOUDWARN'
{"systemMessage":"⚠️ ACHTUNG: Diese Session läuft in der CLOUD auf einem frischen GitHub-Checkout. Willst du das wirklich? Konsequenzen: (1) Ergebnisse verlassen die Session NUR als Pushes nach origin — jeder Commit landet auf GitHub. (2) Keine lokalen Dateien, kein lokales Memory. (3) Kein Rückkanal zu lokalen Sessions — Antworten nur über dieses Transkript oder Commits.","hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"CLOUD-SESSION: Du läufst in der Cloud auf einem frischen Checkout dieses Repos. Bestätige das im ersten Satz deiner ersten Antwort und frage den Operator, ob die Aufgabe wirklich hier laufen soll, BEVOR du irgendetwas pushst. In Commits, Dateien und PR-Texten stehen nur neutrale Technik und Fakten; Einschätzungen, Motive und Strategie bleiben im Chat — das gilt auch für Commit-Messages."}}
CLOUDWARN
