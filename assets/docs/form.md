# Form

A container widget for grouping together and validating multiple form field inputs, such as `TextFormField`.

## Description

The `Form` widget serves as a container for managing input form fields, validation logic, and overall form state. Inside a `Form`, fields like `TextFormField` can be configured with custom validator callbacks. By assigning a `GlobalKey<FormState>` to the Form, you can programmatically validate, reset, or save all field values simultaneously.

## Key Properties

- **key**: Required to reference the `FormState` in order to validate or reset fields programmatically.
- **autovalidateMode**: Dictates when validation occurs (e.g. disabled, always checking, or checking on user interaction).
- **child**: The widget tree containing the form field inputs.
- **onChanged**: A callback invoked whenever any of the sub-form-fields are modified.
