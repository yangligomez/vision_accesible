# 👁️ Visión AI: asistente de voz para la accesibilidad visual

![Flutter](https://img.shields.io/badge/Flutter-Dart-02569B?logo=flutter)
![Plataformas](https://img.shields.io/badge/plataformas-Android%20%7C%20iOS-informational)
![Licencia](https://img.shields.io/badge/licencia-MIT-green)

App móvil en Flutter pensada para personas con baja visión o ceguera: se maneja **hablando** y responde **en voz alta**, en español.

## Funciones

- 🎙️ **Comandos de voz:** reconoce lo que dices (prioriza el español de Colombia) y responde con voz.
- 🔊 **Lector de texto:** escribe o pega un texto y la app lo lee en voz alta. También puedes pedirlo por voz: *"lee el texto"*.
- 🕒 **Hora y fecha habladas:** *"¿qué hora es?"*, *"¿qué día es hoy?"*.
- ♿ **Pensada para lectores de pantalla:** el estado del asistente se anuncia como región en vivo (TalkBack / VoiceOver), los botones tienen etiquetas accesibles y la animación decorativa se excluye de la lectura.
- 🌀 **Retroalimentación visual:** una esfera animada cambia de color y movimiento según el estado (en reposo, escuchando, procesando o hablando) y reacciona al volumen de tu voz.

## Comandos disponibles

| Dices… | Visión AI responde |
|---|---|
| "Hola" | Se presenta |
| "¿Qué hora es?" | La hora actual |
| "¿Qué día es hoy?" / "la fecha" | La fecha completa |
| "Lee el texto" | Lee lo que está en el lector |
| "¿Quién eres?" | Explica para qué sirve |
| "Ayuda" | Lista lo que puede hacer |
| "Gracias" | Responde con cortesía |

## Tecnologías

- **Flutter / Dart** con Material 3
- [`speech_to_text`](https://pub.dev/packages/speech_to_text) para el reconocimiento de voz
- [`flutter_tts`](https://pub.dev/packages/flutter_tts) para la síntesis de voz
- `CustomPainter` para la animación de la esfera

## Cómo ejecutarla

Necesitas [Flutter](https://docs.flutter.dev/get-started/install) instalado y un celular o emulador con micrófono.

```bash
git clone https://github.com/yangligomez/vision_accesible.git
cd vision_accesible
flutter pub get
flutter run
```

La primera vez, la app pide permiso para usar el micrófono.

## Pruebas

La interpretación de comandos está separada de la interfaz (`lib/comandos.dart`), así que se prueba sin micrófono ni parlante:

```bash
flutter test
```

## Estructura

```
lib/
├── main.dart       # Interfaz, micrófono, voz y animación
└── comandos.dart   # Interpretación de los comandos de voz (lógica pura)
test/
└── comandos_test.dart
```

## Próximos pasos

- Leer texto desde fotos con la cámara (OCR).
- Describir objetos y escenas con visión por computador.
- Activación por palabra clave, sin tocar la pantalla.

## Autor

**Yang Li Gómez Uribe**, Tecnología en Desarrollo de Software, Universidad del Valle.

## Licencia

[MIT](LICENSE)
