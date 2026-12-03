# screen_only

Generates a single screen file. No cubit, no folder, no `main.dart` changes.

## Variables

| Name | Type | Default | Description |
|---|---|---|---|
| `name` | string | — | Screen name, e.g. `login` |
| `use_material` | boolean | `true` | Import `material_ui` instead of `flutter/material.dart` |

## Usage

```bash
mason make screen_only -o lib/features
```

Input `login` produces `lib/features/login_screen.dart`.
