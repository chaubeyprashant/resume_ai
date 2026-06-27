# ResumeAI

AI-powered ATS-friendly resume builder and job toolkit built with Flutter.

## Features

- **ATS Resume Builder** — 12 resume sections with drag-and-drop ordering
- **AI Resume Writer** — Gemini-powered summary, experience, and project improvements
- **AI Cover Letter Generator**
- **Job Description Matcher**
- **ATS Score Checker**
- **AI Interview Questions**
- **Resume PDF Export** — selectable text, A4/Letter support
- **15 ATS-friendly templates** (2 free, rest premium-ready)
- **Offline support** — local Hive storage with autosave
- **Authentication** — Email, Google, Guest mode via Supabase
- **Dark mode & localization** (EN/ES)

## Tech Stack

| Layer | Technology |
|-------|-----------|
| UI | Flutter, Material 3 |
| State | Riverpod, Flutter Hooks |
| Routing | GoRouter |
| Models | json_serializable (immutable + copyWith) |
| Local DB | Hive |
| Backend | Supabase (Auth, PostgreSQL, Storage) |
| AI | Google Gemini Free API |
| PDF | pdf + printing packages |

## Getting Started

### 1. Install dependencies

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

### 2. Configure environment

Run with dart-defines (never commit API keys):

```bash
flutter run \
  --dart-define=SUPABASE_URL=https://your-project.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=your-anon-key \
  --dart-define=GEMINI_API_KEY=your-gemini-key
```

### 3. Set up Supabase

1. Create a free project at [supabase.com](https://supabase.com)
2. Run `supabase/schema.sql` in the SQL Editor
3. Enable Email and Google auth providers
4. Enable anonymous sign-in for guest mode

### 4. Get Gemini API key

1. Visit [Google AI Studio](https://aistudio.google.com)
2. Create a free API key
3. Pass it via `--dart-define=GEMINI_API_KEY=...`

## Project Structure

```
lib/
├── core/           # Config, theme, router, utils, widgets
├── features/
│   ├── authentication/
│   ├── dashboard/
│   ├── resume/
│   ├── templates/
│   ├── ai/
│   └── settings/
├── shared/         # Models, services, repositories
├── app.dart
├── bootstrap.dart
└── main.dart
```

## Architecture

Clean Architecture with:
- **Presentation** — Screens, widgets, Riverpod providers
- **Domain** — Models, repository interfaces
- **Data** — Hive/Supabase repository implementations
- **Services** — AI, PDF, secure storage

## Monetization (Ready)

| Tier | Features |
|------|----------|
| Free | 2 templates, 10 AI requests/day, local storage |
| Premium | All templates, unlimited AI, cloud sync, no ads |

## Testing

```bash
flutter test
```

## License

Private — not for publication.
