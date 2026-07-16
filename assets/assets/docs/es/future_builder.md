# FutureBuilder

Un widget que construye su subárbol basándose en la última instantánea (snapshot) de una computación asíncrona, sirviendo como puente entre la obtención de datos basada en `Future` y el árbol de widgets síncrono de Flutter.

## ¿Qué es?

`FutureBuilder<T>` se suscribe a un `Future<T>` y llama a su función `builder` cada vez que cambia el estado de la conexión: primero mientras está en espera (mostrando un cargador), luego cuando la computación finaliza con datos o un error (mostrando el contenido o un mensaje de error). Esto elimina la necesidad de variables de estado manuales y llamadas a `setState` para rastrear los eventos del ciclo de vida asíncrono.

El `builder` recibe un `BuildContext` y un `AsyncSnapshot<T>`, que contiene el estado de la conexión (`none`, `waiting`, `active`, `done`) y los datos (`data`) o el error (`error`). Al verificar `snapshot.connectionState` y `snapshot.hasData`, puedes renderizar la interfaz de usuario adecuada para cada fase.

Un detalle importante: si el `future` pasado a `FutureBuilder` se crea en línea (inline) dentro del método `build` (por ejemplo, `future: fetchData()`), este se reiniciará en cada reconstrucción (rebuild). Crea siempre el `Future` en `initState` y almacénalo en un campo de la clase, luego pasa ese campo a `FutureBuilder`.

## Firma del Constructor

```dart
FutureBuilder<T>({
  Key? key,
  Future<T>? future,
  T? initialData,
  required Widget Function(BuildContext, AsyncSnapshot<T>) builder,
})
```

## Propiedades Clave

| Propiedad | Tipo | Predeterminado | Descripción |
|---|---|---|---|
| `future` | `Future<T>?` | `null` | La computación asíncrona cuyo resultado maneja las reconstrucciones. |
| `builder` | `Widget Function(BuildContext, AsyncSnapshot<T>)` | requerido | Se llama en cada cambio de estado; devuelve el subárbol de widgets para la instantánea actual. |
| `initialData` | `T?` | `null` | Valor semilla opcional que se muestra antes de que se complete el future, evitando un parpadeo de estado vacío. |

## Pautas de Uso

- Almacena el `Future` en un campo de estado de un `StatefulWidget` (asignado en `initState`), no en línea en el método `build`. Los futures en línea se vuelven a crear en cada reconstrucción, reiniciando la computación innecesariamente.
- Maneja siempre los tres casos en el `builder`: `connectionState == waiting` (muestra `CircularProgressIndicator`), `snapshot.hasError` (muestra un mensaje de error) y `snapshot.hasData` (muestra el contenido).
- Usa `initialData` para poblar previamente el widget con un valor almacenado en caché o predeterminado, de modo que los usuarios no vean un estado vacío o de carga si los datos ya están disponibles.
- Para fuentes de datos basadas en flujos (por ejemplo, actualizaciones de bases de datos en tiempo real), usa `StreamBuilder` en lugar de `FutureBuilder`.
- Evita anidar múltiples widgets `FutureBuilder` para datos que deberían obtenerse juntos; combina los futures usando `Future.wait([...])` y usa un único `FutureBuilder<List<dynamic>>`.
- En aplicaciones de producción, prefiere soluciones de gestión de estado (Provider, Riverpod, Bloc) con capas de repositorio dedicadas sobre un `FutureBuilder` puro para flujos asíncronos complejos; `FutureBuilder` es mejor para búsquedas de datos simples y aisladas.

## Ejemplo de Código

```dart
// FutureBuilder que obtiene datos de usuario con estados de carga y error
class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  late Future<Map<String, String>> _userFuture;

  @override
  void initState() {
    super.initState();
    _userFuture = _fetchUser(); // Asignado una sola vez en initState
  }

  Future<Map<String, String>> _fetchUser() async {
    await Future.delayed(const Duration(seconds: 2));
    return {'name': 'Ada Lovelace', 'role': 'Engineer'};
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, String>>(
      future: _userFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        final user = snapshot.data!;
        return ListTile(
          title: Text(user['name']!),
          subtitle: Text(user['role']!),
        );
      },
    );
  }
}
```

## Widgets Relacionados

- **StreamBuilder** — la contraparte basada en streams de `FutureBuilder`; úsalo cuando la fuente de datos emita múltiples valores a lo largo del tiempo.
- **CircularProgressIndicator** — el indicador de carga estándar para mostrar mientras `connectionState == waiting`.
- **AsyncSnapshot** — el objeto recibido por `builder`; inspecciona sus campos `connectionState`, `data` y `error` para tomar decisiones en la interfaz de usuario.
- **ValueListenableBuilder** — una alternativa para fuentes síncronas de `ValueListenable` que no involucran futures.
