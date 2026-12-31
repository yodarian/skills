# German

The rules in [SKILL.md](SKILL.md) apply to German text, with the same numbers.
This file gives the German forms of each rule. Never translate the text. Keep
the author's form of address (du or Sie), spelling, and gendering choice.

## Rules 3, 9, 25, 28, 29: sentence shape

**3. Trailing participle phrases.**

- Before: "Der Dienst cached die Antworten, wodurch die Performance gesteigert und die Nutzererfahrung verbessert wird."
- After: "Der Dienst cached die Antworten. Die mittlere Antwortzeit sinkt von 400 ms auf 90 ms."

**9. Contrast frame** ("nicht nur ..., sondern auch ...").

- Before: "Das Tool ist nicht nur schnell, sondern auch zuverlässig."
- After: "Das Tool führt die Testsuite in 40 Sekunden aus und brach seit Mai nie ab."

**25. Generic conclusions.** Delete "Zusammenfassend lässt sich sagen, dass ...",
"Fazit:" followed by a restatement, and "Die Zukunft bleibt spannend". Give the
decision or the next step instead.

**28. One idea per sentence.** The Bandwurmsatz is the German form. Split at
each new idea, put the verb where the reader expects it, and avoid long
insertions between subject and verb.

**29. Active voice.** Nominal style and "man" hide the actor.

- Before: "Die Durchführung der Überprüfung der Konfiguration erfolgt durch das Team."
- After: "Das Team prüft die Konfiguration."
- Before: "Es wird empfohlen, dass die Abhängigkeiten regelmäßig aktualisiert werden."
- After: "Aktualisiere die Abhängigkeiten jede Woche."

Break up compound-noun piles such as
"Benutzerauthentifizierungsfehlerbehandlungsroutine" into "Behandlung von
Anmeldefehlern" when the compound hurts reading. Keep established technical
compounds.

## Rules 5, 7, 8, 23, 24, 26, 27, 31, 32: words and claims

| Rule | Tell                                                                              | Rewrite                                                                                      |
| ---- | --------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| 5    | "Experten sind sich einig, dass ...", "Studien zeigen"                            | Name the source or delete: "Laut Postmortem vom 3. März hätte ein Test den Fehler gefangen." |
| 7    | "Darüber hinaus", "Des Weiteren", "Zusätzlich" at the start of many sentences     | Delete, or use "Auch" or "Und" only when the link carries meaning                            |
| 7    | "von entscheidender Bedeutung", "maßgeblich", "essenziell"                        | "wichtig", or say why it matters                                                             |
| 7    | "eintauchen in", "die Landschaft der ..."                                         | "untersuchen", "die ..."                                                                     |
| 7    | "nahtlos", "robust", "umfassend", "ganzheitlich", "innovativ"                     | Say what it does: "läuft ohne Neustart", "deckt 12 Endpunkte ab"                             |
| 8    | "dient als", "fungiert als", "stellt ... dar", "bietet"                           | "ist", "hat"                                                                                 |
| 23   | "Es ist wichtig zu beachten, dass ...", "In der heutigen schnelllebigen Welt ..." | Delete, then state the fact                                                                  |
| 23   | "im Rahmen von", "in Bezug auf", "hinsichtlich"                                   | "bei", "für", "zu"                                                                           |
| 23   | "gewährleisten", "sicherstellen, dass" as filler                                  | "prüfen", "erzwingen", or cut                                                                |
| 24   | "Unter Umständen könnte es eventuell gegebenenfalls zu Verzögerungen kommen."     | "Es kann zu Verzögerungen kommen."                                                           |
| 26   | "Fundament", "Hebel", "Nexus", "Paradigma", "Nordstern"                           | The concrete word                                                                            |
| 27   | "leistungsstark und flexibel"                                                     | "Die Lösung verarbeitet 5.000 Anfragen pro Sekunde und lädt Regeln aus YAML."                |
| 31   | "leveragen", "Learnings", "Impact" where a German word exists                     | "nutzen", "Erkenntnisse", "Wirkung"                                                          |
| 32   | "das Herzstück des Systems", "im Dornröschenschlaf"                               | "die zentrale Klasse", "wird seit 2022 nicht mehr aufgerufen"                                |

For rule 31, keep an English term when it is the established one in the
project's glossary or the field ("Commit", "Branch", "Pull Request"). Follow
`GLOSSARY.md` for the project's chosen terms, and keep one name per thing
(rule 11).

## Rules 20, 22: chatbot phrases

| Tell                                       | Rewrite         |
| ------------------------------------------ | --------------- |
| "Gerne!", "Natürlich!", "Sehr gute Frage!" | Answer directly |
| "Ich hoffe, das hilft dir weiter."         | Delete          |
| "Lass mich wissen, falls du Fragen hast."  | Delete          |

## Rules 13, 15 to 19, 33: formatting

- **13. Dashes.** The Gedankenstrich, a dash set off by spaces, is as common
  an AI tell in German as the em dash is in English. Use a period or a comma.
- **17. Headings.** Sentence case in German means capitalizing only the first
  word and the nouns, as normal spelling already requires. Do not capitalize
  every word.
- **19. Quotes.** Use „...“ or straight quotes consistently. Do not mix in
  English curly quotes.
- **33. Abbreviations.** Spell out "z. B.", "d. h.", "usw." and "bzw." in
  prose when the sentence reads naturally without them. Spell out arrows.
- Keep German number forms and dates unchanged, such as 1.000, 3,5 s, and 3. März 2025.
