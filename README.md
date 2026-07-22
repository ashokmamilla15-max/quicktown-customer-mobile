# quicktown-customer-mobile

Flutter customer app for QuickTown (Android + iOS).

**Status:** Phase 1 — repository scaffolding only. Boots to a
placeholder screen; no real features implemented.

## ⚠️ Required first step (not done in this scaffold)

This scaffold was generated **without the Flutter SDK available**
(sandboxed environment, no network access to install it), so the
`android/` and `ios/` platform folders — which are normally generated
by the Flutter tool itself — are **not included**. Before this project
will build or run, you must run:

```bash
flutter create . --project-name quicktown_customer --org com.quicktown
flutter pub get
```

from the repo root. This generates the platform folders in place
without touching the `lib/`, `l10n/`, or `test/` directories already
provided. Then verify:

```bash
flutter analyze
flutter test
flutter run
```

## Layout

```
lib/
  main.dart              app entrypoint, locale setup (en/te/hi)
  core/
    theme/                app-wide theming
    config/, network/,   added Phase 3 onward (API client, env config)
    routing/, localization/
  features/
    auth/ home/ catalog/ search/ cart/ checkout/
    orders/ tracking/ profile/ support/
    — one directory per feature, each with its target phase noted
      in its README.md
l10n/                     ARB translation files (en, te, hi) — draft
                           translations, need native-speaker review
                           before production
test/                     widget/unit tests
```

## Localization

Three launch languages: English, Telugu, Hindi (`l10n/app_*.arb`).
**The Telugu and Hindi strings are draft/machine-assisted and must be
reviewed by native speakers before shipping** — flagged inline in each
file. Never hardcode user-facing strings in Dart source; add new keys
to `app_en.arb` first, then translate.

## Roadmap

Built out feature-by-feature per the project roadmap — see each
`lib/features/*/README.md` for that feature's target phase. Do not
implement ahead of sequence without discussing dependencies first
(e.g. checkout depends on cart + auth + address management).
