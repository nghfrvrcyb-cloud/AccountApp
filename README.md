# AccountApp

Beginner-friendly iOS SwiftUI app with Supabase authentication and an account screen.

## 1) Create the Xcode project

1. Open Xcode.
2. Create a new iOS App project named `AccountApp` (SwiftUI + Swift).
3. Save the project in this repository root so it sits beside the `AccountApp/` source folders.

## 2) Add Supabase Swift package

In Xcode:

1. `File` -> `Add Package Dependencies...`
2. Package URL: `https://github.com/supabase/supabase-swift`
3. Add products: `Supabase` and `Auth` (Xcode may include dependencies automatically).

## 3) Add secrets file

1. Copy `Secrets.plist.example` to `Secrets.plist`.
2. Fill in:
   - `SUPABASE_URL`
   - `SUPABASE_ANON_KEY`
3. Ensure `Secrets.plist` is part of your app target in Xcode.
4. `AppConfig` reads from `Secrets.plist` first, then falls back to target Info keys if needed.

`Secrets.plist` is gitignored.

## 4) Add source files to target

Add the files under `AccountApp/` to your app target in Xcode (`File` -> `Add Files to "AccountApp"...`).

## 5) Next milestones

- Session gate in `RootView` (login vs account)
- Email/password sign up and sign in
- Account profile fetch from `profiles` table
- Security event logging phase (IP/device metadata via Edge Function)
