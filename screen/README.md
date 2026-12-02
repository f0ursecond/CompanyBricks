# screen

Generates a screen widget with a Cubit and an empty State.

## Variables

| Name | Type | Description |
|---|---|---|
| `name` | string | Screen name, e.g. `login` |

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
