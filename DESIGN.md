# Limitations — Visuell designspecifikation 1.0 (iPhone)

Bygger på Design Specification 0.1. Scope: huvudvy, utmaningskort, feedbackvy.

Designriktning (beslutad): mörk bakgrund, diskret punktmönster, minimalistisk layout, blå accentfärg, tydlig typografi, gott om tomrum, en utmaning i taget.

## 1. Designtokens

### Färger
| Token | Värde | Användning |
|---|---|---|
| `bg` | `#0B0B10` | Sidbakgrund |
| `bgCard` | `#16161E` | Utmaningskort |
| `line` | `rgba(255,255,255,0.08)` | Kanter, avgränsare |
| `accent` | `#4C8DFF` | Create-knapp, kicker, aktiva tillstånd |
| `textPrimary` | `#F5F5F7` | Rubrik, instruktion |
| `textSecondary` | `rgba(245,245,247,0.60)` | Sekundär text, inaktiva element |
| `dot` | `rgba(255,255,255,0.05)` | Punktmönster |

### Typografi (systemfont, SF Pro)
| Stil | Vikt | Storlek | Användning |
|---|---|---|---|
| Wordmark | Semibold | 15 pt | "Limitations", ensam centrerad i toppen |
| Kicker | Semibold, small caps, letter-spacing 0.08em | 11 pt | Kategori över rubrik |
| Rubrik | Bold | 28 pt | Utmaningens rubrik |
| Instruktion | Regular | 17 pt, line-height 1.45 | 1–2 meningar |
| Knapp | Semibold | 17 pt | Create |
| Sekundär | Regular | 13–15 pt | "Behöver du en idé?", etiketter |

### Punktmönster
1 pt stora punkter i `dot`, rutnät 24 pt, täcker hela bakgrunden under allt innehåll.

### Geometri
- Kort: hörnradie 24 pt, padding 28 pt horisontellt / 32 pt vertikalt.
- Create-knapp: fullbredd pill, höjd 56 pt, hörnradie 28 pt.
- Sidmarginaler: 24 pt. Innehåll centrerat vertikalt mellan wordmark och knapp.

## 2. Vy 1 — Huvudvy

Referensram: 390 × 844 pt (iPhone 14/15), safe areas respekteras.

Beslut: **inga knappar i toppen**. Gränssnittet består av endast två element: utmaningskortet och Create. Wordmarken ligger ensam, liten och centrerad.

```
┌────────────────────────────┐
│                            │
│        Limitations         │  ← wordmark, 15 pt semibold
│                            │
│   ┌──────────────────────┐ │
│   │ RHYTHM · CREATIVE    │ │  ← kicker, accentfärg
│   │                      │ │
│   │ Lämna ett tomrum.    │ │  ← rubrik 28 pt bold
│   │                      │ │
│   │ Spela ett enkelt     │ │  ← instruktion
│   │ riff. Ta sedan bort  │ │
│   │ en del av det …      │ │
│   │                      │ │
│   │ Behöver du en idé? ▾ │ │  ← frivillig, expanderar idéer
│   └──────────────────────┘ │
│                            │
│  ┌────────────────────────┐│
│  │         Create         ││  ← accentfärg, fullbredd, 56 pt — enda knappen
│  └────────────────────────┘│
└────────────────────────────┘
```

### Element och beteende
- **Create** (nere, enda knappen): vid tryck visas feedbackarket för den aktuella övningen (se §4). När användaren satt betyg 1–5 byts kortet ut mot nästa utmaning med övergång (se §5).
- **Återgå till föregående utmaning**: löses med **svepgest från vänster kant** (standard iOS back-gest) — ingen synlig knapp. Föregående utmaning sparas i historik. Har appen ingen historik än (första öppningen) gör gesten inget.
- **Uppåtpil**: borttagen. Funktionen var aldrig definierad.
- **Avsluta**: ingen knapp. På iPhone stängs appar via systemgest; rundans naturliga slut är feedbackarket. Ingen "quit"-knapp behövs.
- **Utmaningskort**: centrerat, maxbredd = skärmbredd − 48 pt.

### Appflöde (rund-loopen)
Öppna app → utmaning visas direkt → spela → **Create** → betygsätt inspiration 1–5 → nästa utmaning visas. Två tryck mellan varje övning, inga andra vägval.

## 3. Vy 2 — Utmaningskortet (innehållsstruktur)

Fyra möjliga delar per spec:

1. **Kicker** — kategorier, små bokstäver, accentfärg. Ex: `RHYTHM · CREATIVE CHALLENGE`, `STRINGS · 2 STRÄNGAR + ACKORDTONER`.
2. **Rubrik** — kort och lockande. Ex: "Lämna ett tomrum.", "Tre toner.", "Två strängar räcker."
3. **Instruktion** — en eller två meningar. Användaren ska kunna börja spela direkt utan vidare vägledning.
4. **Frivilliga idéer** — dold sektion bakom "Behöver du en idé? ▾". Vid tryck expanderas den med mjuk animation och visar 1–3 förslag. Kan fällas ihop igen. Aldrig obligatorisk. Saknas idéer visas inte toggle-länken alls.

Exempel (från spec 0.1):
> **RHYTHM · CREATIVE CHALLENGE**
> **Lämna ett tomrum.**
> Spela ett enkelt riff. Ta sedan bort en del av det och försök behålla samma musikaliska känsla.
> *Behöver du en idé?*
> → Prova att ta bort en ton, en takt eller ett anslag. Låt tystnaden bli en del av riffet.

## 4. Vy 3 — Feedbackvy

Visas som ett ark (sheet) ovanpå huvudvyn varje gång användaren trycker Create — den enda obligatoriska feedbacken efter en utmaning. Endast **en** fråga.

```
┌────────────────────────────┐
│                            │
│  Hur mycket inspiration    │  ← 20 pt semibold, centrerad
│  väckte övningen?          │
│                            │
│   😐    🙂    😊    🤩    🔥 │  ← 5 steg, stora emojis
│  Inte   Lite   En    Mycket Massor
│  alls         del            │  ← etiketter 11 pt sekundär
│                            │
│  (val bekräftas direkt,    │
│   arket tonar ut och nytt  │
│   utmaningskort visas)     │
└────────────────────────────┘
```

- Ett tryck väljer betyg 1–5; arket stängs och nästa utmaning visas. Ingen bekräftelseknapp.
- Ingen svårighetsbedömning (beslutad bortvald).
- Arkets bakgrund: `bgCard`, hörnradie 24 pt upptill, toning av bakgrunden bakom.

## 5. Rörelse
- **Create → nytt kort**: feedbackarket presenteras (0.3 s); efter betyg tonar arket ut, gammalt kort byts med toning (0.25–0.3 s, ease-out).
- **Idéer expanderar**: höjd animeras (0.25 s), pilen roterar 180°.
- **Svep tillbaka**: kortet glider åt höger medan föregående kort kommer in från vänster (standard iOS).

## 6. Tillstånd
- **Första öppningen**: ingen historik än — svepgesten gör inget; första utmaning visas direkt (minimera avståndet app → spela).
- **Utan frivilliga idéer**: "Behöver du en idé?" visas inte alls.
- **Lokalt**: allt innehåll lokalt i prototypen — inget nätverksberoende.

## 7. Tillgänglighet
- Minsta tryckyta 44 pt. Kontrast minst 4.5:1 för text (uppfylls med tokens ovan mot `bg`).
- VoiceOver: kortet läses upp som en enhet (kicker + rubrik + instruktion), idéer som expanderbar grupp; svepgesten har en VoiceOver-motsvarighet.
- Dynamic Type: rubrik/instruktion skalas med systeminställningen.

## 8. Beslutade ändringar och öppna frågor

Beslutade (denna version):
- Toppbar med knappar borttagen — endast liten centrerad wordmark.
- Uppåtpil borttagen.
- Tillbaka = svepgest, ej knapp.
- Ingen "avsluta"-knapp (iOS hanterar stängning; feedbackarket är rundens slut).
- Knappen heter **"New Random Limitation Exercise"** och fungerar som skip: nästa utmaning direkt, utan betyg.
- Betygsättningen (frågan "Väckte övningen inspiration och lust?" + fem emojis 1–5) ligger synlig direkt under knappen på huvudvyn — ett tryck betygsätter nuvarande övning och skapar nästa direkt. Inget separat ark.

Ännu öppna:
- Exakt utmaningsbibliotek och kombinationsmotor (byggs i nästa steg).
- Algoritm för återkomst av övningar (principen Bekant/Nytt/Överraskning är beslutad).
