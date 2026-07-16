# Stepper

Un widget de paso a paso (stepper) de Material Design que guía a los usuarios a través de un proceso de varios pasos mediante la visualización del progreso en una secuencia numerada de pasos.

## ¿Qué es?

`Stepper` renderiza una secuencia de objetos `Step`, cada uno con un título, un subtítulo opcional, un cuerpo de contenido y un indicador de estado (activo, completado, error, deshabilitado o indexado). Es particularmente útil para formularios de varios pasos, flujos de pago (checkout), secuencias de incorporación (onboarding) y cualquier proceso donde los pasos posteriores dependan de la finalización de los anteriores.

El widget admite dos orientaciones de diseño: **vertical** (predeterminado, cada paso se expande hacia abajo con su contenido) y **horizontal** (los pasos se muestran como una fila de indicadores en la parte superior con el contenido del paso activo debajo). Los steppers verticales son más comunes en dispositivos móviles, mientras que los horizontales funcionan bien en pantallas más anchas.

`Stepper` gestiona qué paso es visible en función de `currentStep`, pero no maneja la navegación automáticamente; el widget padre debe actualizar `currentStep` en respuesta a los callbacks `onStepContinue` and `onStepCancel`. Los botones predeterminados de Continuar y Cancelar se pueden reemplazar por completo usando `controlsBuilder`.

## Firma del Constructor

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

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `steps` | `List<Step>` | requerido | La lista ordenada de widgets `Step` que define cada etapa. |
| `currentStep` | `int` | `0` | Índice del paso activo actualmente. |
| `type` | `StepperType` | `vertical` | Dirección del diseño: `StepperType.vertical` o `StepperType.horizontal`. |
| `onStepContinue` | `void Function()?` | `null` | Se llama cuando el usuario toca el botón de Continuar. |
| `onStepCancel` | `void Function()?` | `null` | Se llama cuando el usuario toca el botón de Cancelar/Atrás. |
| `onStepTapped` | `void Function(int)?` | `null` | Se llama cuando el usuario toca un indicador de paso directamente. |
| `controlsBuilder` | `Widget Function(BuildContext, ControlsDetails)?` | `null` | Reemplaza los botones de Continuar/Cancelar predeterminados con widgets personalizados. |
| `elevation` | `double?` | `2.0` | Elevación de la sombra de la tarjeta del stepper (solo para el tipo horizontal). |
| `connectorColor` | `MaterialStateProperty<Color>?` | theme | Color de las líneas que conectan los indicadores de los pasos. |
| `connectorThickness` | `double?` | `1.0` | Grosor de las líneas conectoras entre los indicadores de paso. |
| `stepIconBuilder` | `Widget Function(int, StepState)?` | `null` | Constructor personalizado para el icono circular de cada paso. |

## Pautas de Uso

- Actualiza siempre `currentStep` en los callbacks `onStepContinue` y `onStepCancel` incrementando o decrementando el valor en `setState`. El widget `Stepper` no tiene estado (stateless); no avanzará por sí solo.
- Valida los campos de formulario del paso actual dentro de `onStepContinue` antes de avanzar `currentStep`. Establece el `Step.state` en `StepState.error` cuando falle la validación para proporcionar una retroalimentación visual.
- Usa `controlsBuilder` para reemplazar los botones de texto predeterminados con widgets `FilledButton` y `OutlinedButton` de estilo personalizado que coincidan con el lenguaje de diseño de tu aplicación.
- Prefiere `StepperType.vertical` para pantallas móviles y formularios con contenido largo por paso; usa `StepperType.horizontal` para flujos cortos tipo asistente (wizard) en pantallas más anchas.
- Mantén cada paso enfocado en un solo propósito; evita incluir demasiados campos en un solo paso, ya que esto anula el propósito de un flujo guiado.
- Marca los pasos completados con `StepState.complete` para dar a los usuarios una sensación clara de progreso y permitirles volver a visitar los pasos completados si se proporciona `onStepTapped`.

## Ejemplo de Código

```dart
// Stepper vertical de dos pasos con gestión de estado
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

## Widgets Relacionados

- **LinearProgressIndicator** — muestra el progreso general como una barra; úsalo junto al `Stepper` o en su lugar cuando no se necesite un diseño paso a paso.
- **PageView** — una alternativa deslizable al `Stepper` para pantallas de incorporación (onboarding) sin los indicadores numéricos de paso.
- **Form** — envuelve el contenido de cada paso en un widget `Form` y usa una `GlobalKey<FormState>` para realizar la validación antes de avanzar.
- **AlertDialog** — úsalo para confirmar el abandono del proceso cuando el usuario intente cancelar un flujo de varios pasos con datos no guardados.
