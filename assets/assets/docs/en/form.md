# Form

A Flutter widget that acts as a container for grouping, validating, saving, and resetting multiple form field inputs.

## What is it?

The `Form` widget does not render any visible UI on its own — its role is purely organizational and functional. It wraps a tree of form field widgets (typically `TextFormField`, but also custom `FormField<T>` subclasses) and registers them under a shared `FormState`. By assigning a `GlobalKey<FormState>` to the `Form`, you can call three critical methods from anywhere in the widget tree:

- `formKey.currentState!.validate()` — runs every field's `validator` callback and returns `true` if all pass.
- `formKey.currentState!.save()` — calls each field's `onSaved` callback, where you collect the final values.
- `formKey.currentState!.reset()` — restores all fields to their `initialValue`.

This approach centralizes form logic: validation, error display, and data collection happen through the `Form`/`FormState` API rather than scattered across individual controllers. It also integrates with `autovalidateMode` to trigger validation automatically on every user change or after the first failed submit attempt.

In Flutter, `Form` is a stateless widget from the API perspective, but it creates a `FormState` stateful element under the hood. It is the standard pattern for any screen with user data entry — registration screens, checkout forms, profile editors, etc.

## Constructor Signature

```dart
Form({
  Key? key,
  required Widget child,
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled,
  VoidCallback? onChanged,
  bool? canPop,
  PopInvokedWithResultCallback<Object?>? onPopInvokedWithResult,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `key` | `GlobalKey<FormState>` | recommended | Provides programmatic access to `FormState` for validate/save/reset. |
| `child` | `Widget` | required | The widget subtree containing form fields. Typically a `Column` of `TextFormField` widgets. |
| `autovalidateMode` | `AutovalidateMode` | `disabled` | Controls when fields auto-validate: `disabled`, `always`, or `onUserInteraction`. |
| `onChanged` | `VoidCallback?` | `null` | Called whenever any descendant `FormField` value changes. |
| `canPop` | `bool?` | `null` | When `false`, prevents the route from being popped (e.g., to warn about unsaved changes). |
| `onPopInvokedWithResult` | `PopInvokedWithResultCallback<Object?>?` | `null` | Callback invoked when a pop attempt is made; used alongside `canPop` for unsaved-data guards. |

## Usage Guidelines

- Always assign a `GlobalKey<FormState>` to the `Form` widget. Without it, you cannot call `validate()`, `save()`, or `reset()` — making the `Form` container pointless.
- Use `AutovalidateMode.onUserInteraction` for a good UX balance: fields only show error messages after the user has interacted with them, not immediately on screen load.
- Call `validate()` before `save()`. Running `save()` on an invalid form may propagate incorrect or empty values to your data model.
- Use `TextFormField` (not `TextField`) for text inputs inside a `Form`. `TextFormField` accepts a `validator` and an `onSaved` callback that integrate directly with `FormState`.
- Guard navigation away from an incomplete form using `canPop: false` and `onPopInvokedWithResult` to show a confirmation dialog before discarding unsaved changes.
- For complex forms, break the `Form` content into smaller reusable widgets — `Form` does not need to be the direct parent of each `FormField`; it only needs to be an ancestor in the widget tree.

## Code Example

```dart
// Login form with validation
final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
String _email = '';
String _password = '';

Form(
  key: _formKey,
  autovalidateMode: AutovalidateMode.onUserInteraction,
  child: Column(
    children: [
      TextFormField(
        decoration: const InputDecoration(
          labelText: 'Email',
          border: OutlineInputBorder(),
        ),
        keyboardType: TextInputType.emailAddress,
        validator: (String? value) {
          if (value == null || !value.contains('@')) {
            return 'Enter a valid email address';
          }
          return null;
        },
        onSaved: (String? value) => _email = value ?? '',
      ),
      const SizedBox(height: 16),
      TextFormField(
        decoration: const InputDecoration(
          labelText: 'Password',
          border: OutlineInputBorder(),
        ),
        obscureText: true,
        validator: (String? value) {
          if (value == null || value.length < 8) {
            return 'Password must be at least 8 characters';
          }
          return null;
        },
        onSaved: (String? value) => _password = value ?? '',
      ),
      const SizedBox(height: 24),
      ElevatedButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            _formKey.currentState!.save();
            // Submit _email and _password
          }
        },
        child: const Text('Login'),
      ),
    ],
  ),
)
```

## Related Widgets

- **TextFormField** — the primary form field widget inside a `Form`; adds `validator` and `onSaved` callbacks to a `TextField`.
- **FormField** — the abstract base class for creating custom form fields that integrate with `FormState`.
- **TextField** — a standalone text input not connected to a `Form`; use when you manage state manually with a `TextEditingController`.
- **GlobalKey** — required to access `FormState` methods from outside the `Form` widget itself.
