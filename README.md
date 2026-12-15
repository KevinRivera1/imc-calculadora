# Mi Primera Calculadora — Calculadora de IMC (Flutter)

Aplicación móvil y de escritorio desarrollada con **Flutter** que calcula el **Índice de Masa Corporal (IMC)** a partir del peso y la altura del usuario, y presenta una clasificación con color, mensaje descriptivo y recomendación.

> **Estado del proyecto:** académico / en desarrollo. La aplicación funciona de extremo a extremo en las plataformas habilitadas por Flutter, sin backend ni persistencia de datos.

---

## Tabla de contenido

1. [Descripción general](#descripción-general)
2. [Objetivos](#objetivos)
3. [Funcionalidades principales](#funcionalidades-principales)
4. [Tech Stack](#tech-stack)
5. [Requisitos previos](#requisitos-previos)
6. [Instalación y configuración](#instalación-y-configuración)
7. [Variables de entorno](#variables-de-entorno)
8. [Comandos de desarrollo](#comandos-de-desarrollo)
9. [Estructura del proyecto](#estructura-del-proyecto)
10. [Arquitectura y componentes](#arquitectura-y-componentes)
11. [Lógica de negocio: cálculo del IMC](#lógica-de-negocio-cálculo-del-imc)
12. [Interfaces públicas (API interna)](#interfaces-públicas-api-interna)
13. [Ejemplos de uso](#ejemplos-de-uso)
14. [Pruebas](#pruebas)
15. [Lineamientos de desarrollo y contribución](#lineamientos-de-desarrollo-y-contribución)
16. [Despliegue](#despliegue)
17. [Solución de problemas](#solución-de-problemas)
18. [Autores y responsables](#autores-y-responsables)
19. [Licencia](#licencia)

---

## Descripción general

**Mi Primera Calculadora** es una aplicación Flutter que implementa una calculadora de IMC. El usuario selecciona su género, ajusta su altura mediante un control deslizante e incrementa o decrementa su peso y edad con botones. Al presionar **Calcular**, la aplicación navega a una pantalla de resultados donde se muestra:

- El valor del IMC con dos decimales.
- La categoría correspondiente (`BAJO`, `NORMAL`, `SOBREPESO`, `OBESIDAD`).
- Un mensaje descriptivo y un color asociado a la categoría.

La aplicación es completamente **offline**: no consume APIs, no requiere autenticación y no almacena datos del usuario. El estado vive en memoria mediante `StatefulWidget` y `setState`.

---

## Objetivos

- Proveer una herramienta simple y visual para estimar el IMC.
- Practicar una arquitectura Flutter por capas ligeras: `core`, `components` y `screens`.
- Mantener una base de código legible, analizable estáticamente y cubierta por una prueba de widget del flujo principal.
- Servir como proyecto base extensible para futuras funcionalidades (persistencia, historial, internacionalización, etc.).

---

## Funcionalidades principales

| Funcionalidad | Descripción | Estado |
| --- | --- | --- |
| Selección de género | Tarjetas para `Hombre` / `Femenino` con resaltado visual. | ✅ Implementado (solo visual) |
| Ajuste de altura | Slider de **150 cm a 220 cm** en pasos de 1 cm. | ✅ Implementado |
| Ajuste de peso | Botones `+` / `−` para incrementar o decrementar el peso. | ✅ Implementado |
| Ajuste de edad | Botones `+` / `−` para incrementar o decrementar la edad. | ✅ Implementado |
| Cálculo de IMC | Fórmula `peso / altura²` con la altura en metros. | ✅ Implementado |
| Clasificación del resultado | Categoría, color y mensaje según el IMC. | ✅ Implementado |
| Navegación | Pantalla de inicio → pantalla de resultado → regreso. | ✅ Implementado |
| Persistencia | Historial o almacenamiento local. | ❌ No implementado |
| Integración de género/edad en el cálculo | El IMC no depende de estas variables. | ❌ No implementado |
| Backend / API REST | Servicios externos. | ❌ No aplica |

### Limitaciones conocidas

- El **género** seleccionado se resalta visualmente, pero **no se envía ni se usa** en el cálculo.
- La **edad** se captura en la pantalla principal, pero **no se usa** en el cálculo.
- El peso y la edad **no tienen límites mínimos/máximos**; los botones permiten valores negativos.
- El resultado se muestra con la etiqueta `"peso"` aunque el valor es un **IMC** (kg/m²).
- El botón de refrescar de la `AppBar` no tiene acción asociada.
- No existe persistencia: al cerrar la aplicación se pierden los valores seleccionados.
- No hay internacionalización; los textos están en español y codificados directamente en los widgets.

---

## Tech Stack

| Categoría | Tecnología | Versión |
| --- | --- | --- |
| Lenguaje | Dart | `>=3.14.0 <4.0.0` |
| Framework UI | Flutter (canal stable) | `>=3.47.0` |
| Paquete de UI | [`material_ui`](https://pub.dev/packages/material_ui) | `^1.1.0` (lock: `1.13.0`) |
| Iconografía iOS | [`cupertino_icons`](https://pub.dev/packages/cupertino_icons) | `^1.0.8` (lock: `1.0.9`) |
| Lints | [`flutter_lints`](https://pub.dev/packages/flutter_lints) | `^6.0.0` |
| Pruebas | `flutter_test` (SDK) | — |
| Gestión de estado | `StatefulWidget` + `setState` | — |
| Navegación | `Navigator` + `MaterialPageRoute` | — |
| Plataformas | Android, iOS, Web, Linux, macOS, Windows | — |

> El proyecto importa `package:material_ui/material_ui.dart` en lugar de `package:flutter/material.dart`. Mantén esta convención en los archivos nuevos para conservar la consistencia.

---

## Requisitos previos

Antes de instalar el proyecto, verifica que tu entorno cumpla con lo siguiente:

| Herramienta | Versión mínima | Verificación |
| --- | --- | --- |
| Flutter SDK | `3.47.0` (stable) | `flutter --version` |
| Dart SDK | `3.14.0` | `dart --version` |
| Git | Cualquier versión reciente | `git --version` |
| Android Studio / SDK | Requerido para Android | `flutter doctor` |
| Xcode + CocoaPods | Requerido para iOS/macOS (solo macOS) | `flutter doctor` |
| Chrome | Requerido para Web | `flutter devices` |
| Visual Studio Build Tools | Requerido para Windows | `flutter doctor` |

Ejecuta el diagnóstico completo del entorno:

```bash
flutter doctor -v
```

Resuelve los elementos marcados con `✗` antes de continuar. Acepta las licencias de Android si es necesario:

```bash
flutter doctor --android-licenses
```

---

## Instalación y configuración

1. **Clonar el repositorio**

   ```bash
   git clone https://github.com/KevinRivera1/calculadora-imc
   cd calculadora-imc
   ```

2. **Instalar dependencias**

   ```bash
   flutter pub get
   ```

3. **Verificar dispositivos disponibles**

   ```bash
   flutter devices
   ```

4. **Ejecutar la aplicación**

   ```bash
   flutter run -d <device_id>
   ```

   Ejemplos:

   ```bash
   flutter run -d chrome      # Web
   flutter run -d android     # Emulador o dispositivo Android
   flutter run -d windows     # Windows
   ```

5. **Verificar la instalación**

   ```bash
   flutter analyze
   flutter test
   ```

No se requiere configuración adicional, claves, servicios ni base de datos.

### Configuración del editor (opcional)

- **VS Code:** instala las extensiones *Flutter* y *Dart*.
- **Android Studio / IntelliJ:** instala los plugins *Flutter* y *Dart* y abre la carpeta raíz del proyecto.

---

## Variables de entorno

Este proyecto **no requiere variables de entorno**: es una aplicación local sin backend, autenticación ni servicios externos.

Si en el futuro se integran APIs o servicios que requieran configuración, se recomienda:

1. Versionar únicamente una plantilla `.env.example` **sin credenciales reales**.
2. Mantener los archivos `.env` fuera del control de versiones (agregar `.env` a `.gitignore`).
3. Inyectar configuración en tiempo de compilación con `--dart-define` y leerla con `String.fromEnvironment`.

Plantilla sugerida (solo si se agregan integraciones):

```dotenv
# .env.example — plantilla, no contiene secretos
API_BASE_URL=https://api.example.com
API_KEY=your_api_key_here
```

Ejemplo de ejecución con variables inyectadas:

```bash
flutter run --dart-define=API_BASE_URL=https://api.example.com
```

---

## Comandos de desarrollo

| Acción | Comando |
| --- | --- |
| Instalar/actualizar dependencias | `flutter pub get` |
| Ejecutar en un dispositivo | `flutter run -d <device_id>` |
| Listar dispositivos | `flutter devices` |
| Listar emuladores | `flutter emulators` |
| Análisis estático | `flutter analyze` |
| Formatear código | `dart format .` |
| Verificar formato (CI) | `dart format --output=none --set-exit-if-changed .` |
| Ejecutar pruebas | `flutter test` |
| Pruebas con cobertura | `flutter test --coverage` |
| Compilar APK (release) | `flutter build apk --release` |
| Compilar App Bundle | `flutter build appbundle --release` |
| Compilar Web | `flutter build web --release` |
| Compilar iOS | `flutter build ios --release` |
| Compilar Linux | `flutter build linux --release` |
| Compilar macOS | `flutter build macos --release` |
| Compilar Windows | `flutter build windows --release` |
| Limpiar artefactos | `flutter clean` |
| Actualizar dependencias | `flutter pub upgrade` |

---

## Estructura del proyecto

```text
mi_primera_calculadora/
├── android/                  # Proyecto Android (Gradle, manifiestos, recursos)
├── ios/                      # Proyecto iOS (Xcode, CocoaPods)
├── linux/                    # Runner de escritorio Linux
├── macos/                    # Runner de escritorio macOS
├── web/                      # Shell web (index.html, manifest, íconos)
├── windows/                  # Runner de escritorio Windows
├── assets/
│   └── images/
│       ├── female.png        # Ilustración para la opción "Femenino"
│       └── male.png          # Ilustración para la opción "Hombre"
├── lib/
│   ├── main.dart             # Punto de entrada y configuración de MaterialApp
│   ├── core/
│   │   ├── app_colors.dart   # Paleta de colores centralizada
│   │   └── text_style.dart   # Estilos de texto reutilizables
│   ├── components/
│   │   ├── gender_selector.dart  # Selector visual de género
│   │   ├── height_selector.dart  # Slider de altura (150–220 cm)
│   │   └── number_selector.dart  # Selector numérico (+/−) para peso y edad
│   └── screens/
│       ├── home_screen.dart      # Formulario principal (estado de la app)
│       └── resolve_screen.dart   # Resultado, clasificación y navegación
├── test/
│   └── widget_test.dart      # Prueba de widget del flujo completo de IMC
├── analysis_options.yaml     # Reglas del analizador y lints
├── pubspec.yaml              # Metadatos, dependencias y assets
├── pubspec.lock              # Versiones exactas resueltas
├── .metadata                 # Metadatos del proyecto Flutter
└── README.md
```

---

## Arquitectura y componentes

La aplicación sigue una organización por responsabilidad, sin capas de servicio ni gestores de estado externos:

- **`core/`**: valores transversales de presentación (colores y tipografía).
- **`components/`**: widgets reutilizables y autocontenidos.
- **`screens/`**: pantallas que componen la UI y coordinan la navegación.
- **`main.dart`**: arranque, tema global y `Scaffold` principal.

### Flujo de navegación

```mermaid
flowchart TD
    A[main.dart<br/>MyApp] --> B[HomeScreen]
    B --> C[GenderSelector]
    B --> D[HeightSelector]
    B --> E[NumberSelector · PESO]
    B --> F[NumberSelector · EDAD]
    B -->|"Calcular → Navigator.push"| G[ResolveScreen]
    G -->|"Finalizar → Navigator.pop"| B
```

### Flujo de datos

```mermaid
sequenceDiagram
    participant U as Usuario
    participant H as HomeScreen
    participant C as Componentes
    participant R as ResolveScreen

    U->>C: Ajusta altura, peso y edad
    C->>H: Callbacks (setState)
    H-->>C: Nuevos valores
    U->>H: Presiona "Calcular"
    H->>R: Navigator.push(height, weight)
    R-->>U: IMC + clasificación
    U->>R: Presiona "Finalizar"
    R->>H: Navigator.pop()
```

### Responsabilidad de cada archivo

| Archivo | Responsabilidad |
| --- | --- |
| `lib/main.dart` | `runApp`, `MaterialApp`, `AppBar` global y fondo de la aplicación. Desactiva el banner de debug y fija el título `Calculadora`. |
| `lib/screens/home_screen.dart` | Mantiene el estado `selectedAge` (20), `selectedWeight` (80) y `selectedHeight` (170). Compone los selectores y navega a `ResolveScreen`. |
| `lib/screens/resolve_screen.dart` | Recibe `height` y `weight`, calcula el IMC, determina categoría/color/mensaje y permite volver. |
| `lib/components/gender_selector.dart` | Selección visual entre `Hombre` y `Femenino` con estado local. |
| `lib/components/height_selector.dart` | Slider controlado de altura entre 150 y 220 cm, con 70 divisiones. |
| `lib/components/number_selector.dart` | Tarjeta numérica con botones `+`/`−`; recibe título, valor y callbacks. |
| `lib/core/app_colors.dart` | Paleta estática: primario, secundario, acento y fondos. |
| `lib/core/text_style.dart` | `AppTextStyles.bodyText`: texto blanco, 18 px, negrita. |

---

## Lógica de negocio: cálculo del IMC

La fórmula se implementa en `ResolveScreen.bodyResolve`:

```dart
double fixedHeight = height / 100;          // cm → m
double resultResolve = weight / (fixedHeight * fixedHeight);
```

Equivalente matemático:

```text
IMC = peso (kg) / [altura (m)]²
```

### Clasificación implementada

| IMC | Categoría | Color | Mensaje |
| --- | --- | --- | --- |
| `< 18.5` | `BAJO` | Azul | Debes alimentarte mejor |
| `< 24.9` | `NORMAL` | Verde | Sigue asi tu peso es ideal |
| `< 29.99` | `SOBREPESO` | Naranja | Debes mejorar tu alimentación |
| `≥ 29.99` | `OBESIDAD` | Rojo | Cuidar tu salud es importante no la descuides |

**Valores por defecto:** peso `80 kg`, altura `170 cm`, edad `20`.
Con esos valores el resultado es `80 / 1.70² ≈ 27.68` → `SOBREPESO`.

> El IMC es un indicador poblacional y no un diagnóstico médico. La aplicación no considera edad, sexo, composición corporal ni condiciones clínicas.

---

## Interfaces públicas (API interna)

El proyecto **no expone una API REST**; su superficie pública son los widgets y sus parámetros. Estas son las firmas relevantes:

### `HeightSelector`

| Parámetro | Tipo | Obligatorio | Descripción |
| --- | --- | --- | --- |
| `valueHeightSelector` | `double` | Sí | Altura actual en centímetros. |
| `onHeightChanged` | `Function(double)` | Sí | Callback invocado al mover el slider. |

### `NumberSelector`

| Parámetro | Tipo | Obligatorio | Descripción |
| --- | --- | --- | --- |
| `title` | `String` | Sí | Etiqueta mostrada (p. ej. `PESO`, `EDAD`). |
| `value` | `int` | Sí | Valor actual. |
| `onIncrement` | `Function()` | Sí | Acción del botón `+`. |
| `onDecrement` | `Function()` | Sí | Acción del botón `−`. |

### `ResolveScreen`

| Parámetro | Tipo | Obligatorio | Descripción |
| --- | --- | --- | --- |
| `height` | `double` | Sí | Altura en centímetros. |
| `weight` | `int` | Sí | Peso en kilogramos. |

### `GenderSelector`

Sin parámetros públicos. Gestiona su selección con estado interno (`selectedGender`).

---

## Ejemplos de uso

### Ejecutar la aplicación

```bash
flutter pub get
flutter run -d chrome
```

### Navegar a la pantalla de resultados

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => ResolveScreen(
      height: selectedHeight,
      weight: selectedWeight,
    ),
  ),
);
```

### Reutilizar el selector numérico

```dart
NumberSelector(
  title: "PESO",
  value: selectedWeight,
  onIncrement: () => setState(() => selectedWeight++),
  onDecrement: () => setState(() => selectedWeight--),
)
```

### Consumir la paleta y la tipografía

```dart
Container(
  color: AppColors.acent,
  child: Text('ALTURA', style: AppTextStyles.bodyText),
);
```

---

## Pruebas

La suite actual contiene una prueba de widget que valida el flujo completo:

- Renderizado de la pantalla principal (`Mi Calculadora`, selectores y botón).
- Valores por defecto (`80 kg`, `170 cm`).
- Navegación al presionar **Calcular**.
- Resultado esperado: `27.68 peso` y categoría `SOBREPESO`.

Ejecutar:

```bash
flutter test
```

Cobertura:

```bash
flutter test --coverage
```

El reporte se genera en `coverage/lcov.info`. Para una vista HTML (requiere `lcov` instalado):

```bash
genhtml coverage/lcov.info -o coverage/html
```

### Recomendaciones para nuevas pruebas

- Extraer la lógica de IMC y clasificación a una capa testeable (`core/` o `domain/`) para probarla con pruebas unitarias puras.
- Cubrir los límites de clasificación: `18.5`, `24.9`, `29.99`.
- Probar los botones `+`/`−` y los límites de peso/edad.
- Añadir pruebas de widgets para `GenderSelector`, `HeightSelector` y `NumberSelector` de forma aislada.

---

## Lineamientos de desarrollo y contribución

### Convenciones de código

- Seguir las reglas de `analysis_options.yaml` (`flutter_lints`).
- Ejecutar `dart format .` antes de cada commit.
- Ejecutar `flutter analyze` sin errores ni warnings nuevos.
- Mantener la separación `core` / `components` / `screens`.
- Preferir widgets pequeños, reutilizables y con parámetros explícitos.
- Usar `const` siempre que sea posible.
- Centralizar colores y estilos en `core`; evitar valores hardcodeados en pantallas.
- Documentar decisiones relevantes con comentarios breves, no obvios.

### Flujo de contribución

1. Crear una rama descriptiva:

   ```bash
   git checkout -b feat/nombre-de-la-funcionalidad
   ```

2. Implementar el cambio con pruebas.
3. Verificar localmente:

   ```bash
   dart format .
   flutter analyze
   flutter test
   ```

4. Crear commits siguiendo **Conventional Commits**:

   ```text
   feat(components): add weight bounds validation
   fix(resolve): correct BMI threshold for obesity
   test(core): cover BMI classification boundaries
   docs(readme): document deployment steps
   ```

5. Abrir un Pull Request describiendo el cambio, su motivación y las pruebas ejecutadas.

### Checklist de Pull Request

- [ ] El código compila en al menos una plataforma.
- [ ] `flutter analyze` pasa sin errores.
- [ ] `flutter test` pasa.
- [ ] Se agregaron o actualizaron pruebas cuando corresponde.
- [ ] La documentación se actualizó si cambió el comportamiento.
- [ ] No se incluyen credenciales, archivos `.env` ni artefactos de build.

---

## Despliegue

El proyecto puede compilarse para las plataformas habilitadas por Flutter. No existe CI/CD configurado en el repositorio; los builds se generan manualmente.

### Android

```bash
flutter build apk --release
flutter build appbundle --release
```

- APK: `build/app/outputs/flutter-apk/app-release.apk`
- AAB: `build/app/outputs/bundle/release/app-release.aab`

Antes de publicar en Google Play:

1. Cambiar el `applicationId` (`com.example.mi_primera_calculadora`) por un identificador propio.
2. Configurar la firma de release en `android/app/build.gradle.kts` y `key.properties`.
3. Actualizar `version` en `pubspec.yaml`.

### iOS / macOS (solo macOS)

```bash
flutter build ios --release
flutter build macos --release
```

- Configurar *Signing & Capabilities* en Xcode con un equipo de desarrollo.
- Ejecutar `pod install` dentro de `ios/` si CocoaPods lo requiere.

### Web

```bash
flutter build web --release
```

Salida en `build/web`. Puede desplegarse en cualquier hosting estático (GitHub Pages, Firebase Hosting, Netlify, Vercel, Nginx).

Ejemplo local:

```bash
cd build/web
python3 -m http.server 8080
```

### Escritorio

```bash
flutter build linux --release
flutter build windows --release
```

> La compilación de cada plataforma debe realizarse en su sistema operativo correspondiente (Windows para Windows, macOS para iOS/macOS, Linux para Linux).

---

## Solución de problemas

| Problema | Causa probable | Solución |
| --- | --- | --- |
| `flutter: command not found` | Flutter no está en `PATH`. | Agregar `flutter/bin` al `PATH` y reiniciar la terminal. |
| `No connected devices` | No hay emulador ni dispositivo activo. | Ejecutar `flutter devices`, iniciar un emulador o conectar un dispositivo con depuración USB. |
| Error de assets (`male.png`, `female.png`) | Assets no declarados o no obtenidos. | Verificar `assets/images/` en `pubspec.yaml`, ejecutar `flutter pub get` y reiniciar la app. |
| `Target of URI doesn't exist: package:material_ui/...` | Dependencias no instaladas. | `flutter pub get`; si persiste, `flutter clean && flutter pub get`. |
| `RenderFlex overflowed` | Pantalla pequeña o teclado abierto. | Probar en un viewport mayor; envolver contenido en `SingleChildScrollView` si se agregan más campos. |
| Falla la prueba por tamaño de pantalla | El layout depende del viewport. | La prueba fija `physicalSize` y `devicePixelRatio`; mantén esa configuración o usa `tester.binding.setSurfaceSize`. |
| Error de licencias Android | Licencias no aceptadas. | `flutter doctor --android-licenses`. |
| Error de CocoaPods en iOS | Pods desactualizados. | `cd ios && pod install --repo-update`. |
| Cambios en `pubspec.yaml` sin efecto | Caché de build. | `flutter clean && flutter pub get && flutter run`. |
| El resultado no cambia con género/edad | Comportamiento actual del proyecto. | Ver [Limitaciones conocidas](#limitaciones-conocidas); requiere implementación futura. |


