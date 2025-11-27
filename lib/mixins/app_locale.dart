mixin AppLocale {
  static const String title = 'title';
  static const String greeting = 'greeting';
  static const String fiveMin = 'five_min';
  static const String videoCall = 'video_call';
  static const String description = 'description';
  static const String next = 'next';

  static const Map<String, dynamic> EN = {
    title: 'Title',
    greeting: 'Hello!',
    fiveMin: 'Five min',
    videoCall: 'Video call',
    description:
    'Start a new relationship with your partner by 5 minutes live call to introduce each other',
    next: 'Next',
  };

  static const Map<String, dynamic> ES = {
    title: 'Título',
    greeting: '¡Hola!',
    fiveMin: 'Cinco minutos',
    videoCall: 'Videollamada',
    description:
    'Inicia una nueva relación con tu pareja mediante una videollamada de 5 minutos para conocerse',
    next: 'Siguiente',
  };


  static const Map<String, dynamic> DE = {
    title: 'Titel',
    greeting: 'Hallo!',
    fiveMin: 'Fünf Minuten',
    videoCall: 'Videoanruf',
    description:
    'Beginnen Sie eine neue Beziehung mit Ihrem Partner durch einen 5-minütigen Videoanruf, um sich gegenseitig vorzustellen',
    next: 'Weiter',
  };
}
