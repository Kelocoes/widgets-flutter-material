# Form

Un widget de Flutter que actúa como un contenedor para agrupar, validar, guardar y restablecer múltiples entradas de campos de formulario.

## ¿Qué es?

El widget `Form` no representa ninguna interfaz de usuario visible por sí mismo; su función es puramente organizativa y funcional. Envuelve un árbol de widgets de campos de formulario (típicamente `TextFormField`, pero también subclases personalizadas de `FormField<T>`) y los registra bajo un `FormState` compartido. Al asignar una clave global `GlobalKey<FormState>` al `Form`, puede llamar a tres métodos críticos desde cualquier lugar del árbol de widgets:

- `formKey.currentState!.validate()` — ejecuta la función de devolución de llamada `validator` de cada campo y devuelve `true` si todos pasan.
- `formKey.currentState!.save()` — llama a la función de devolución de llamada `onSaved` de cada campo, donde recopila los valores finales.
- `formKey.currentState!.reset()` — restablece todos los campos a su valor inicial (`initialValue`).

Este enfoque centraliza la lógica del formulario: la validación, la visualización de errores y la recopilación de datos ocurren a través de la API de `Form`/`FormState` en lugar de estar dispersas en controladores individuales. También se integra con `autovalidateMode` para activar la validación automáticamente con cada cambio del usuario o después del primer intento fallido de envío.

En Flutter, `Form` es un widget con estado (stateful widget) desde la perspectiva de la API, pero crea un elemento con estado `FormState` internamente. Es el patrón estándar para cualquier pantalla con entrada de datos del usuario: pantallas de registro, formularios de pago, editores de perfil, etc.

## Firma del Constructor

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

## Propiedades Clave

| Propiedad | Tipo | Por Defecto | Descripción |
|---|---|---|---|
| `key` | `GlobalKey<FormState>` | recomendado | Proporciona acceso mediante programación a `FormState` para validate/save/reset. |
| `child` | `Widget` | requerido | El subárbol de widgets que contiene los campos del formulario. Típicamente un `Column` de widgets `TextFormField`. |
| `autovalidateMode` | `AutovalidateMode` | `disabled` | Controla cuándo se autovalidan los campos: `disabled`, `always`, o `onUserInteraction`. |
| `onChanged` | `VoidCallback?` | `null` | Se llama cada vez que cambia el valor de cualquier `FormField` descendiente. |
| `canPop` | `bool?` | `null` | Cuando es `false`, evita que la ruta sea eliminada de la pila (por ejemplo, para advertir sobre cambios no guardados). |
| `onPopInvokedWithResult` | `PopInvokedWithResultCallback<Object?>?` | `null` | Función de devolución de llamada invocada cuando se intenta salir de la pantalla; se utiliza junto con `canPop` para proteger los datos no guardados. |

## Directrices de Uso

- Asigne siempre una clave global `GlobalKey<FormState>` al widget `Form`. Sin ella, no podrá llamar a `validate()`, `save()` o `reset()`, lo que haría inútil al contenedor `Form`.
- Use `AutovalidateMode.onUserInteraction` para lograr un buen equilibrio de experiencia de usuario: los campos solo muestran mensajes de error después de que el usuario haya interactuado con ellos, no inmediatamente al cargar la pantalla.
- Llame a `validate()` antes de `save()`. Ejecutar `save()` en un formulario inválido puede propagar valores incorrectos o vacíos a su modelo de datos.
- Use `TextFormField` (not `TextField`) para entradas de texto dentro de un `Form`. `TextFormField` acepta una función de devolución de llamada `validator` y otra `onSaved` que se integran directamente con `FormState`.
- Proteja la navegación para evitar salir de un formulario incompleto utilizando `canPop: false` y `onPopInvokedWithResult` para mostrar un diálogo de confirmación antes de descartar los cambios no guardados.
- Para formularios complejos, divida el contenido del `Form` en widgets reutilizables más pequeños; el `Form` no necesita ser el padre directo de cada `FormField`; solo necesita ser un ancestro en el árbol de widgets.

## Ejemplo de Código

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

## Widgets Relacionados

- **TextFormField** — el widget de campo de formulario principal dentro de un `Form`; añade funciones de devolución de llamada `validator` y `onSaved` a un `TextField`.
- **FormField** — la clase base abstracta para crear campos de formulario personalizados que se integran con `FormState`.
- **TextField** — una entrada de texto independiente no conectada a un `Form`; utilícelo cuando gestione el estado manualmente con un `TextEditingController`.
- **GlobalKey** — requerido para acceder a los métodos de `FormState` desde fuera del propio widget `Form`.
