# screen

Generates a screen widget with a Cubit and an empty State.

## Variables

| Name | Type | Description |
|---|---|---|
| `name` | string | Screen name, e.g. `login` |
| `use_material` | boolean | Import `material_ui` instead of `flutter/material.dart` (default `true`) |

## Usage

```bash
mason make screen
```

Input `login` produces:

```
login/
├── login_screen.dart
└── cubit/
    ├── login_cubit.dart
    └── login_state.dart
```

## Hook

After generating, the brick registers the new cubit in `lib/main.dart`, right
below the `// mason:providers` marker inside `MultiBlocProvider`.

Add the marker once in your project:

```dart
MultiBlocProvider(
  providers: [
    // mason:providers
    BlocProvider(create: (context) => ProfileCubit()),
  ],
  child: ...
)
```

The hook skips `main.dart` when the cubit is generated outside `lib/`, when
the marker is missing, or when the cubit is already registered. It does not
add `BlocProvider` if the file already contains one for that cubit.
