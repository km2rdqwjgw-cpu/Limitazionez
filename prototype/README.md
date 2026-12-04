# Limitations — SwiftUI-prototyp

Körbar prototyp av designspecen (DESIGN.md): huvudvy med utmaningskort + Create,
feedbackark med inspirationsbetyg 1–5, svep åt höger för föregående utmaning.

## Kom igång
1. Skapa ett nytt projekt i Xcode: File → New → Project → App (SwiftUI, iOS)
2. Byt ut de genererade filerna mot filerna i denna mapp
3. Lägg till `challenges.json` i projektet (dra in i projektträdet, välj "Copy items" och din app-target)
4. Kör på simulator eller din iPhone

## Filer
- `LimitationsApp.swift` — app-entry, laddar biblioteket
- `ContentView.swift` — huvudvy: punktmönster, wordmark, kort, Create, svepgest
- `ChallengeCardView.swift` — utmaningskortet med frivilliga idéer
- `FeedbackSheet.swift` — arket "Hur mycket inspiration väckte övningen?" (1–5)
- `ChallengeStore.swift` — tillstånd: aktuell utmaning, historik, betyg
- `Challenge.swift` — modell som matchar challenges.json
- `Theme.swift` / `DotPattern.swift` — färger och punktmönster enligt specen
