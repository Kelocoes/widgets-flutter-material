# Stepper

A Material Design stepper widget that guides users through a multi-step process by displaying progress through a numbered sequence of steps.

## What is it?

`Stepper` renders a sequence of `Step` objects, each with a title, optional subtitle, content body, and a state indicator (active, complete, error, disabled, or indexed). It is particularly useful for multi-step forms, checkout flows, onboarding sequences, and any process where later steps depend on completing earlier ones.

The widget supports two layout orientations: **vertical** (default, each step expands downward with its content) and **horizontal** (steps are shown as a row of indicators at the top with the active step's content below). Vertical steppers are more common on mobile, while horizontal steppers work well on wider screens.

`Stepper` manages which step is visible based on `currentStep`, but it does not manage navigation automatically — the parent widget must update `currentStep` in response to the `onStepContinue` and `onStepCancel` callbacks. The default Continue and Cancel buttons can be replaced entirely using `controlsBuilder`.

## Constructor Signature

```dart
Stepper({
  Key? key,
  required List<Step> steps,
  ScrollPhysics? physics,
  StepperType type = StepperType.vertical,
  int currentStep = 0,
  void Function()? onStepContinue,
  void Function()? onStepCancel,
  void Function(int)? onStepTapped,
  Widget Function(BuildContext, ControlsDetails)? controlsBuilder,
  double? elevation,
  EdgeInsetsGeometry? margin,
  MaterialStateProperty<Color>? connectorColor,
  double? connectorThickness,
  Widget Function(int, StepState)? stepIconBuilder,
})
```

## Key Properties

| Property | Type | Default | Description |
|---|---|---|---|
| `steps` | `List<Step>` | required | The ordered list of `Step` widgets defining each stage. |
| `currentStep` | `int` | `0` | Index of the currently active step. |
| `type` | `StepperType` | `vertical` | Layout direction: `StepperType.vertical` or `StepperType.horizontal`. |
| `onStepContinue` | `void Function()?` | `null` | Called when the user taps the Continue button. |
| `onStepCancel` | `void Function()?` | `null` | Called when the user taps the Cancel/Back button. |
| `onStepTapped` | `void Function(int)?` | `null` | Called when the user taps a step indicator directly. |
| `controlsBuilder` | `Widget Function(BuildContext, ControlsDetails)?` | `null` | Replaces the default Continue/Cancel buttons with custom widgets. |
| `elevation` | `double?` | `2.0` | Shadow elevation of the stepper's card (horizontal type only). |
| `connectorColor` | `MaterialStateProperty<Color>?` | theme | Color of the lines connecting step indicators. |
| `connectorThickness` | `double?` | `1.0` | Thickness of the connector lines between step indicators. |
| `stepIconBuilder` | `Widget Function(int, StepState)?` | `null` | Custom builder for each step's circle icon. |

## Usage Guidelines

- Always update `currentStep` in `onStepContinue` and `onStepCancel` callbacks by incrementing or decrementing the value in `setState`. The `Stepper` widget is stateless — it will not advance on its own.
- Validate the current step's form fields inside `onStepContinue` before advancing `currentStep`. Set the `Step.state` to `StepState.error` when validation fails to provide visual feedback.
- Use `controlsBuilder` to replace the default text buttons with custom-styled `FilledButton` and `OutlinedButton` widgets that match your app's design language.
- Prefer `StepperType.vertical` for mobile screens and forms with long content per step; use `StepperType.horizontal` for short, wizard-style flows on wider screens.
- Keep each step focused on a single concern — avoid packing too many fields into one step, as it defeats the purpose of the guided flow.
- Mark completed steps with `StepState.complete` to give users a clear sense of progress and allow them to revisit completed steps if `onStepTapped` is provided.

## Code Example

```dart
// Two-step vertical stepper with state management
class CheckoutStepper extends StatefulWidget {
  const CheckoutStepper({super.key});

  @override
  State<CheckoutStepper> createState() => _CheckoutStepperState();
}

class _CheckoutStepperState extends State<CheckoutStepper> {
  int _currentStep = 0;

  @override
  Widget build(BuildContext context) {
    return Stepper(
      currentStep: _currentStep,
      onStepContinue: () {
        if (_currentStep < 1) setState(() => _currentStep++);
      },
      onStepCancel: () {
        if (_currentStep > 0) setState(() => _currentStep--);
      },
      steps: [
        Step(
          title: const Text('Shipping address'),
          content: const TextField(decoration: InputDecoration(labelText: 'Address')),
          isActive: _currentStep >= 0,
          state: _currentStep > 0 ? StepState.complete : StepState.indexed,
        ),
        Step(
          title: const Text('Payment'),
          content: const TextField(decoration: InputDecoration(labelText: 'Card number')),
          isActive: _currentStep >= 1,
        ),
      ],
    );
  }
}
```

## Related Widgets

- **LinearProgressIndicator** — shows overall progress as a bar; use alongside or instead of `Stepper` when step-by-step layout is not needed.
- **PageView** — a swipeable alternative to `Stepper` for onboarding screens without the numbered step indicators.
- **Form** — wrap each step's content in a `Form` widget and use `GlobalKey<FormState>` to validate before advancing.
- **AlertDialog** — use to confirm step abandonment when the user tries to cancel a multi-step flow with unsaved data.