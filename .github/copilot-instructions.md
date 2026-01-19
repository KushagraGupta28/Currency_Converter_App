# Copilot instructions — curreny_converter

This file contains concise, actionable guidance for AI coding agents working on this Flutter project.

- **Big picture:** This is a single-screen Flutter app (multi-platform scaffold) whose entry point is [lib/main.dart](lib/main.dart). The UI is implemented in [lib/curreny_converter_page.dart](lib/curreny_converter_page.dart) as a single StatelessWidget `CurrrencyConverterMaterialPage` (note the project's spelling and class name contain typos: "curreny" and `Currrency...`). There is no backend or HTTP dependency declared in `pubspec.yaml` — currency logic is currently local/UI-only.

- **Key files to inspect/edit:**
  - [pubspec.yaml](pubspec.yaml) — SDK constraints, dependencies (only `cupertino_icons` and `flutter_lints`), and no assets declared.
  - [lib/main.dart](lib/main.dart) — app root; `MaterialApp(home: CurrrencyConverterMaterialPage())`.
  - [lib/curreny_converter_page.dart](lib/curreny_converter_page.dart) — main UI; update this to change layout, colors, input and conversion flow.
  - [test/widget_test.dart](test/widget_test.dart) — example widget test; CI/test expectations reference this.

- **Development / build workflow (use these exact commands):**
  - `flutter pub get` — fetch deps.
  - `flutter analyze` — static analysis (project uses `flutter_lints` and `analysis_options.yaml`).
  - `flutter test` — run unit/widget tests.
  - `flutter run -d windows` — run on Windows desktop (user OS is Windows). To run on Android: `flutter run -d android`.
  - `flutter build apk` / `flutter build windows` / `flutter build web` — produce platform builds.

- **Project-specific patterns & gotchas:**
  - Naming: repository and many symbols use `curreny` (missing 'c'). Do not rename files/classes without updating imports (for example, `lib/main.dart` imports `package:curreny_converter/curreny_converter_page.dart`).
  - UI code lives in a single file `lib/curreny_converter_page.dart`; it uses hard-coded colors and a `TextField` + `TextButton` flow. Convert to a StatefulWidget and use `TextEditingController` when implementing conversion logic.
  - No networking or localization is present — adding packages requires `pubspec.yaml` edits and `flutter pub get`.

- **Examples (where to change for UI improvements):**
  - To change title text or style, edit the `Text("Currency Converter")` in [lib/curreny_converter_page.dart](lib/curreny_converter_page.dart).
  - To wire conversion logic, replace the `TextButton.onPressed` placeholder (`print("button clicked")`) with controller parsing, conversion and setState (or use a state management package).

- **Tests & CI hints:**
  - The codebase has a single sample test at [test/widget_test.dart](test/widget_test.dart). Use `flutter test` locally; CI likely runs the same command.

- **When editing files:**
  - Run `dart format .` or `flutter format .` after edits.
  - Run `flutter analyze` to surface lint issues (project uses `flutter_lints`).

If anything appears missing or you want the agent to focus on a specific UI improvement (theme, layouts, accessibility, or animations), tell me which area and I will update the instructions or implement the change.
