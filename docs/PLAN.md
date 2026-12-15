# Little Learners: Gujarati Match — v1 Plan

## Product definition

A touch-first toddler game (ages ~2–5) for Android/iOS phones and tablets that
teaches Gujarati words. The single mechanic is a **two-piece picture puzzle**:
a picture is cut into a left and a right half; the child drags each half from
the tray into its slot. When the picture is whole, the app celebrates and says
the word in Gujarati.

### Decisions
| Topic | Decision |
|---|---|
| Gameplay | Picture halves puzzle only |
| Content | 12 words in 2 categories: Animals (પ્રાણીઓ) and Fruits (ફળો) |
| Speech | Device TTS (`gu-IN`) now; per-word recordings override TTS when present |
| Platform | Android/iOS phone + tablet first (verified here via web build + widget tests) |

### Words
| Category | English | Gujarati | Transliteration |
|---|---|---|---|
| Animals | Dog | કૂતરો | kutro |
| Animals | Cat | બિલાડી | biladi |
| Animals | Cow | ગાય | gaay |
| Animals | Elephant | હાથી | haathi |
| Animals | Lion | સિંહ | sinh |
| Animals | Fish | માછલી | maachhli |
| Fruits | Mango | કેરી | keri |
| Fruits | Banana | કેળું | kelu |
| Fruits | Apple | સફરજન | safarjan |
| Fruits | Grapes | દ્રાક્ષ | draksh |
| Fruits | Orange | નારંગી | narangi |
| Fruits | Watermelon | તરબૂચ | tarbuch |

## Player flow
1. **Home** — big title, two large category cards with picture + Gujarati
   name, and a star count of completed words.
2. **Puzzle** — a ghosted outline of the whole picture with two drop slots;
   the two halves sit shuffled in a tray below.
   - Correct drop → snap + soft "pop" sound.
   - Wrong slot → piece gently returns to the tray (no failure sound, no penalty).
   - Complete → halves join, tick + sparkles, large Gujarati word with
     transliteration and English, word is spoken. Tapping the picture or a
     speaker button repeats it. A big "next" arrow continues.
3. **Category complete** — celebration screen, back to home.
4. Progress (completed words per category) is saved locally.

## Technical design
```
lib/
  main.dart                     app bootstrap, Provider wiring
  app.dart                      MaterialApp, theme (bundled Noto Sans Gujarati)
  data/words.dart               Word + Category models, the 12-word catalogue
  services/audio_service.dart   TTS + optional recordings + sound effects (interface + real impl)
  services/progress_service.dart  shared_preferences persistence
  features/home/home_screen.dart
  features/puzzle/puzzle_controller.dart  pure game state (testable)
  features/puzzle/puzzle_screen.dart
  features/puzzle/widgets/puzzle_half.dart
  features/puzzle/category_complete_screen.dart
assets/
  images/<id>.svg               original illustrations (one per word)
  audio/sfx/*.wav               original synthesized effects
  audio/words/<id>.mp3          OPTIONAL recordings; override TTS if present
  fonts/NotoSansGujarati-*.ttf  bundled so Gujarati renders everywhere
```
- `AudioService` is an interface so tests use a silent fake (plugins don't run in tests).
- Recording override: if `assets/audio/words/<id>.mp3` is in the asset manifest,
  play it; otherwise speak via `flutter_tts` with `gu-IN`; if the device has no
  Gujarati voice, skip speech (avoid wrong-language pronunciation).

## Cleanup of the prototype
- Remove the old `features/game` code, dead `checkMatch` logic and debug prints.
- Remove `click.mp3` (empty), `dog.mp3`/`testsound.mp3` (third-party Mac
  startup chime — not licensed for distribution).
- Replace the template counter test; rewrite README.

## Milestones
1. Data model, catalogue, illustrations, font, sound effects
2. Services (audio, progress)
3. Puzzle controller + unit tests
4. Screens (home, puzzle, celebration) + widget tests
5. `flutter analyze`, tests, web build, screenshot review at phone & tablet sizes
6. README, commit, push

## v2: harder puzzles and a parent area

### Harder puzzles
| Level | Pieces | Cut |
|---|---|---|
| 1 | 2 | left / right halves |
| 2 | 3 | three vertical strips |
| 3 | 4 | 2 x 2 quarters |

- **Auto mode (default):** each category starts at level 1. Finishing every word in it moves that category up one level, to a maximum of 4 pieces. The stars then reset for the new level.
- **Fixed mode:** a parent can lock the game to 2, 3 or 4 pieces.
- The home cards show the current piece count.

### Parent area
- Reached by a small gear on the home screen, behind a grown-up check: a sum with four answer buttons, which toddlers can't solve.
- Settings: sound effects on/off, spoken words on/off, difficulty (Auto / 2 / 3 / 4 pieces), and which categories are shown (at least one stays on).
- Progress: for each category, the current level and which words have been learned (completed at least once, at any level).
- Reset all progress, with a confirmation.

## v3: paid categories
- **Free:** Animals and Fruits (12 words).
- **Paid, with one-time "unlock all":** Actions (ક્રિયાઓ), Buildings (ઇમારતો) and Body (શરીર), 15 words each.
- **Payments:** Apple App Store and Google Play billing via `in_app_purchase`. No account needed, and "Restore purchases" is available.
- **Grown-up check:** required before the paywall.
- **Parent area:** "Words learned" is removed; there's a Purchases section (unlock, restore).
- **Store setup:** see `docs/IN_APP_PURCHASES.md`. Price TBC.
- **Pictures:** the new illustrations are generated by `tool/art/` (`python3 tool/art/generate.py`).

## v4: more categories, a second language, and speech that works more widely
- **10 more paid categories, 15 words each:** Pets (different words from Animals), Vegetables, Food, Colours, Shapes, Transport, Around the house, Bedroom, Bathroom and Weather. That makes 15 categories and 207 words. The single unlock covers them all.
- **Learn English:** a parent-area choice between "Learn Gujarati" (default, for English speakers) and "Learn English" (for Gujarati speakers). It swaps which language is shown large and spoken, on the cards, the puzzle, the finish screen and the paywall. The parent area itself stays in English.
- **Speech:** the app now picks its own voice. It prefers a Gujarati voice. Failing that, it uses a Hindi voice reading the word in Devanagari, which sounds close. In a browser it waits for the voice list to load. On iPhone it speaks even with the silent switch on. The parent area shows which voice is in use.
- **Paywall:** the unlock button now comes before the list of categories.
- **No overlap between Animals and Pets:** Animals is now wild and farm animals (lion, elephant, tiger, monkey, cow, camel). Dog, cat and fish moved out, since Pets has puppy, kitten and goldfish.
- **Fresh order each visit:** a category's puzzles come in a new random order every time it's opened. Words already done in the current run through the category are skipped, so a child still works through every word before it repeats.

## Later
- Recordings of native-speaker audio (device voice for now), in Gujarati and English
- Translate the parent area into Gujarati for Gujarati-speaking parents
- More categories (numbers, letters)
- App icon and store listing

