import 'package:flutter_test/flutter_test.dart';

import 'package:vision_accesible/comandos.dart';

void main() {
  final ahora = DateTime(2026, 12, 9, 14, 5);

  group('normalizar', () {
    test('pasa a minúsculas y quita tildes', () {
      expect(normalizar('¿Qué HORA es?'), '¿que hora es?');
    });
  });

  group('responderComando', () {
    test('dice la hora', () {
      expect(
        responderComando('¿Qué hora es?', ahora: ahora),
        'Son las 14 y 5 minutos.',
      );
    });

    test('usa singular a la una y un minuto', () {
      expect(
        responderComando('dime la hora', ahora: DateTime(2026, 1, 1, 1, 1)),
        'Es la 1 y 1 minuto.',
      );
    });

    test('dice la fecha', () {
      expect(
        responderComando('¿Qué día es hoy?', ahora: ahora),
        'Hoy es 9 de diciembre del año 2026.',
      );
    });

    test('lee el texto del lector', () {
      expect(
        responderComando(
          'Lee el texto',
          ahora: ahora,
          textoParaLeer: '  Hola mundo  ',
        ),
        'Hola mundo',
      );
    });

    test('avisa cuando no hay texto para leer', () {
      expect(
        responderComando('leer', ahora: ahora),
        'No hay ningún texto para leer.',
      );
    });

    test('"ahora" no se confunde con "hora"', () {
      final respuesta = responderComando(
        'léeme el texto ahora',
        ahora: ahora,
        textoParaLeer: 'Texto de prueba',
      );
      expect(respuesta, 'Texto de prueba');
    });

    test('responde al saludo', () {
      expect(
        responderComando('Hola', ahora: ahora),
        'Hola, soy Visión AI. ¿En qué puedo ayudarte?',
      );
    });

    test('explica qué puede hacer', () {
      expect(responderComando('ayuda', ahora: ahora), contains('la hora'));
    });

    test('responde a un comando desconocido sin fallar', () {
      expect(
        responderComando('pon música', ahora: ahora),
        startsWith('Escuché: pon música.'),
      );
    });
  });
}
