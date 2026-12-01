# Advent of Code

## TDD

Jedes Verhalten entsteht in drei Schritten, jeder mit eigenem Commit:

1. **Red (`test`):** ein Test, der aus dem richtigen Grund fehlschlägt.
2. **Green (`feat`):** die einfachste Lösung, die den Test besteht – nichts darüber hinaus.
   „Fake It“ (Konstante zurückgeben) ist erlaubt; der nächste Test trianguliert
   (Kent Beck, *Test-Driven Development: By Example*, „Green Bar Patterns“).
   Testdaten im Code nachbilden (z. B. `id == 43 ? 2 : 3`) ist kein Fake It.
3. **Refactor (`refactor`):** Nach jedem grünen Schritt Produktivcode und Tests auf
   Wiederholung, Benennung und Struktur prüfen. Gedanken zu Architektur, Wartbarkeit
   und Erweiterbarkeit gehören hierher, nicht in den `feat`-Schritt. Gibt es nichts zu
   tun, das ausdrücklich sagen.

- Neues Verhalten in `lib/` nur mit Test – auch wenn es beim Schreiben des Skripts auffällt.
- Den `feat`-Schritt baue ich in der Regel selbst; Claude schreibt Tests, prüft meine
  Lösung und schlägt Refactorings vor, wenn ich nichts anderes sage.

## Commits

Es gelten die globalen Regeln (Conventional Commits mit Scope, Body mit dem *Warum*). Für dieses Repo kommt hinzu:

- **Scope für Rätsel-Commits:** `<jahr>/<rätsel>/part-<NN>`. Der Rätselname steht in Kleinbuchstaben mit Bindestrichen, der Teil zweistellig.
  Beispiel: `test(2026/dusty-shed/part-01): a new shed should be empty`
- **Scope für Änderungen, die kein Rätsel betreffen:** ein beschreibender Name, z. B. `docs(claude-md): …` oder `docs(readme): …`.
- **TDD-Commits:** Erst `test` mit einer Erwartung („… should …“), dann `feat` mit demselben Verhalten als Tatsache („… is …“ bzw. „one can …“), danach bei Bedarf `refactor`.
- **Start eines neuen Rätsels:** drei `docs`-Commits, jeweils einzeln:
  1. `add instructions for the first challenge` (README.md)
  2. `add sample data` (sample_input.txt)
  3. `add puzzle data` (input.txt)
- Danach folgt das Testgerüst: `test(…): add environment to test …` und `feat(…): add environment to implement …`.
- **Rätsel gelöst:** `docs(…): add puzzle answer` mit der akzeptierten Antwort in der README.
- **Vor jeder Änderung** an einer Datei `git status` prüfen: Ist der vorige Schritt committet? Sonst nachfragen, statt Änderungen zu vermischen.
- `Co-Authored-By: Claude` nur, wenn Claude am Inhalt des Commits mitgeschrieben hat.
- Commits vor Dezember 2026 nutzen noch das alte Format `[<Rätsel> : Part <NN>] <typ>: …`. Sie werden nicht umgeschrieben.
