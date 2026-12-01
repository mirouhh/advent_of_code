# Advent of Code

## Commit-Nachrichten

Es gelten die globalen Regeln (Conventional Commits mit Scope, Body mit dem *Warum*). Für dieses Repo kommt hinzu:

- **Scope für Rätsel-Commits:** `<jahr>/<rätsel>/part-<NN>`. Der Rätselname steht in Kleinbuchstaben mit Bindestrichen, der Teil zweistellig.
  Beispiel: `test(2026/dusty-shed/part-01): a new shed should be empty`
- **Scope für Änderungen, die kein Rätsel betreffen:** ein beschreibender Name, z. B. `docs(claude-md): …` oder `docs(readme): …`.
- **TDD-Paare:** Erst `test` mit einer Erwartung („… should …“), dann `feat` mit demselben Verhalten als Tatsache („… is …“ bzw. „one can …“).
- **Start eines neuen Rätsels:** drei `docs`-Commits, jeweils einzeln:
  1. `add instructions for the first challenge` (README.md)
  2. `add sample data` (sample_input.txt)
  3. `add puzzle data` (input.txt)
- Danach folgt das Testgerüst: `test(…): add environment to test …` und `feat(…): add environment to implement …`.
- Commits vor Dezember 2026 nutzen noch das alte Format `[<Rätsel> : Part <NN>] <typ>: …`. Sie werden nicht umgeschrieben.
