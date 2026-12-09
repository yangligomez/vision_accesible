// INTERPRETACIÓN DE COMANDOS DE VOZ
//
// Lógica pura, sin dependencias de Flutter, para poder probarla
// con pruebas unitarias sin micrófono ni parlante.

const List<String> _meses = [
  'enero',
  'febrero',
  'marzo',
  'abril',
  'mayo',
  'junio',
  'julio',
  'agosto',
  'septiembre',
  'octubre',
  'noviembre',
  'diciembre',
];

/// Pasa el texto a minúsculas y le quita las tildes.
String normalizar(String texto) {
  return texto
      .toLowerCase()
      .replaceAll('á', 'a')
      .replaceAll('é', 'e')
      .replaceAll('í', 'i')
      .replaceAll('ó', 'o')
      .replaceAll('ú', 'u')
      .replaceAll('ü', 'u');
}

/// Indica si [orden] contiene alguna de las [palabras] completas
/// (así "ahora" no se confunde con "hora").
bool _tienePalabra(String orden, List<String> palabras) {
  return palabras.any((p) => RegExp('\\b$p\\b').hasMatch(orden));
}

/// Devuelve la respuesta hablada para un [comando] reconocido por voz.
///
/// [ahora] se recibe como parámetro para que la hora y la fecha
/// se puedan probar; [textoParaLeer] es el contenido del lector de texto.
String responderComando(
  String comando, {
  required DateTime ahora,
  String textoParaLeer = '',
}) {
  final orden = normalizar(comando);

  if (_tienePalabra(orden, ['lee', 'leer', 'lea', 'leeme'])) {
    return textoParaLeer.trim().isEmpty
        ? 'No hay ningún texto para leer.'
        : textoParaLeer.trim();
  }

  if (_tienePalabra(orden, ['hora'])) {
    final minutos = ahora.minute == 1 ? 'minuto' : 'minutos';
    final articulo = ahora.hour == 1 ? 'Es la' : 'Son las';
    return '$articulo ${ahora.hour} y ${ahora.minute} $minutos.';
  }

  if (_tienePalabra(orden, ['fecha']) || orden.contains('que dia')) {
    return 'Hoy es ${ahora.day} de ${_meses[ahora.month - 1]} '
        'del año ${ahora.year}.';
  }

  if (orden.contains('quien eres')) {
    return 'Soy Visión AI, un asistente diseñado '
        'para facilitar la accesibilidad visual.';
  }

  if (_tienePalabra(orden, ['ayuda', 'ayudame'])) {
    return 'Puedes preguntarme la hora, la fecha, '
        'quién soy o pedirme que lea un texto.';
  }

  if (_tienePalabra(orden, ['gracias'])) {
    return 'Con mucho gusto. Estoy aquí para ayudarte.';
  }

  if (_tienePalabra(orden, ['hola', 'buenas', 'buenos'])) {
    return 'Hola, soy Visión AI. ¿En qué puedo ayudarte?';
  }

  return 'Escuché: $comando. '
      'Todavía no tengo una respuesta programada para esa solicitud. '
      'Di "ayuda" para conocer lo que puedo hacer.';
}
