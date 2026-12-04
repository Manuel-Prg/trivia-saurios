import '../models/question.dart';

const List<Question> kQuestions = [
  Question(
    id: 1,
    prompt: '¿Cuántos millones de años tiene aproximadamente la Tierra?',
    options: ['4,6 millones', '460 millones', '4,600 millones'],
    correctIndex: 2,
    fact:
        'La Tierra se formó hace unos 4,600 millones de años, casi un tercio de la edad del universo.',
  ),
  Question(
    id: 2,
    prompt:
        '¿Cuál es la división más grande de la escala del tiempo geológico?',
    options: ['Época', 'Eón', 'Periodo'],
    correctIndex: 1,
    fact:
        'Los eones son la división mayor. Hoy vivimos en el eón Fanerozoico, iniciado hace unos 541 millones de años.',
  ),
  Question(
    id: 3,
    prompt:
        '¿Qué microorganismos ayudaron a aumentar el oxígeno de la atmósfera?',
    options: ['Trilobites', 'Cianobacterias', 'Dinosaurios'],
    correctIndex: 1,
    fact:
        'Las cianobacterias liberaban oxígeno mediante la fotosíntesis hace más de 2,000 millones de años.',
  ),
  Question(
    id: 4,
    prompt:
        '¿A qué época se le conoce como “era de los dinosaurios y reptiles”?',
    options: ['Paleozoico', 'Mesozoico', 'Cenozoico'],
    correctIndex: 1,
    fact:
        'El Mesozoico abarcó de hace 252 a 66 millones de años: la era de los grandes reptiles.',
  ),
  Question(
    id: 5,
    prompt: '¿Los trilobites eran dinosaurios?',
    options: ['Sí', 'No'],
    correctIndex: 1,
    fact:
        'Eran artrópodos marinos, parientes lejanos de cangrejos e insectos, y desaparecieron mucho antes de que existieran los dinosaurios.',
  ),
  Question(
    id: 6,
    prompt: '¿El cangrejo herradura es realmente un cangrejo?',
    options: ['Sí', 'No'],
    correctIndex: 1,
    fact:
        'Es un artrópodo más relacionado con las arañas y los escorpiones: un fósil viviente de más de 400 millones de años.',
  ),
  Question(
    id: 7,
    prompt: '¿De qué color es la sangre del cangrejo herradura?',
    options: ['Roja', 'Azul', 'Verde'],
    correctIndex: 1,
    fact:
        'Su hemocianina utiliza cobre para transportar el oxígeno, por eso su sangre es de color azul.',
  ),
  Question(
    id: 8,
    prompt:
        '¿Cómo se llamaba el enorme supercontinente que comenzó a fragmentarse durante el Mesozoico?',
    options: ['Pangea', 'Gondwana', 'América'],
    correctIndex: 0,
    fact:
        'De la ruptura de Pangea nacieron los continentes actuales; Gondwana fue su mitad sur.',
  ),
  Question(
    id: 9,
    prompt:
        '¿Qué animal de Tabasco nos recuerda la antigüedad de algunos linajes?',
    options: ['Pejelagarto', 'Coatí', 'Tlacuache'],
    correctIndex: 0,
    fact:
        'El pejelagarto apenas ha cambiado en millones de años: un fósil viviente que nada en los ríos tabasqueños.',
  ),
  Question(
    id: 10,
    prompt:
        '¿Cuáles de los siguientes son nombres de reptiles marinos del Mesozoico?',
    options: [
      'Plesiosaurio, Maledictosuchus y Torvoneustes',
      'Papillón, iguana nadadora y dinosaurio',
      'Coral, amonite y trilobite',
    ],
    correctIndex: 0,
    fact:
        'Plesiosauros y cocodrilos marinos como el Maledictosuchus y el Torvoneustes surcaron los mares del Mesozoico.',
  ),
  Question(
    id: 11,
    prompt: '¿Qué tipo de animal era el pliosaurio?',
    options: ['Un pez', 'Un reptil marino', 'Un dinosaurio terrestre'],
    correctIndex: 1,
    fact:
        'Los pliosaurios eran reptiles marinos carnívoros gigantes, caracterizados por cuellos cortos y cabezas enormes con poderosas mandíbulas.',
  ),
  Question(
    id: 12,
    prompt: '¿Qué característica destacaba en el pliosaurio?',
    options: ['Sus alas', 'Sus dientes', 'Su enorme cabeza y poderosas aletas'],
    correctIndex: 2,
    fact:
        'A diferencia de los plesiosaurios de cuello largo, los pliosaurios tenían cuellos muy cortos, cabezas gigantescas y aletas extremadamente fuertes para nadar a gran velocidad.',
  ),
  Question(
    id: 13,
    prompt:
        '¿Qué era se inició hace 4,600 Ma con la formación de la Tierra y terminó hace 4,000 Ma, en él se llevó a cabo la evolución temprana del planeta?',
    options: ['Hádico', 'Mesozoico', 'Cenozoico'],
    correctIndex: 0,
    fact:
        'El eón Hádico es la primera división del tiempo geológico de la Tierra. Durante este eón, el planeta estaba extremadamente caliente y dominado por el magma.',
  ),
  Question(
    id: 14,
    prompt: '¿Qué animal era el Maledictosuchus?',
    options: ['Un cocodrilo marino antiguo', 'Un tiburón', 'Una tortuga'],
    correctIndex: 0,
    fact:
        'Maledictosuchus es un género extinto de cocodrilomorfo metriorrínquido que habitó en los mares durante el Jurásico Medio.',
  ),
  Question(
    id: 15,
    prompt: '¿Dónde vivía el Maledictosuchus?',
    options: ['Solo en ríos', 'En los bosques', 'Totalmente en el mar'],
    correctIndex: 2,
    fact:
        'A diferencia de los cocodrilos actuales, los metriorrínquidos como el Maledictosuchus estaban completamente adaptados a la vida en mar abierto y nunca salían a tierra.',
  ),
  Question(
    id: 16,
    prompt: '¿Qué utilizaba el Maledictosuchus para nadar con fuerza?',
    options: ['Sus patas', 'Una cola fuerte', 'Sus aletas dorsales'],
    correctIndex: 1,
    fact:
        'El Maledictosuchus poseía una aleta caudal en el extremo de su cola y extremidades transformadas en aletas para desplazarse eficientemente en el agua.',
  ),
  Question(
    id: 17,
    prompt:
        '¿Cuál de estos animales tenía una mordida poderosa y dientes hechos para cortar?',
    options: [
      'La tortuga marina',
      'El pejelagarto',
      'El Torvoneustes mexicanus',
    ],
    correctIndex: 2,
    fact:
        'Torvoneustes mexicanus fue un cocodrilo marino prehistórico apodado "el destructor", caracterizado por sus dientes aserrados ideales para desgarrar carne.',
  ),
  Question(
    id: 18,
    prompt: '¿Todos los animales de los mares antiguos eran gigantes y feroces?',
    options: ['Sí', 'No'],
    correctIndex: 1,
    fact:
        'No todos los animales marinos prehistóricos eran colosales; coexistían con una gran diversidad de pequeños peces, moluscos y otros invertebrados marinos.',
  ),
  Question(
    id: 19,
    prompt:
        '¿Cuál de estos también formaba parte de los antiguos ecosistemas marinos?',
    options: [
      'Peces',
      'Tiburones primitivos',
      'Calamares',
      'Todos los anteriores',
    ],
    correctIndex: 3,
    fact:
        'Los mares del Mesozoico rebosaban de vida, incluyendo una inmensa variedad de amonites, peces óseos, tiburones prehistóricos y otros invertebrados.',
  ),
  Question(
    id: 20,
    prompt:
        '¿Cuál de estos animales pertenece a un linaje muy antiguo que ha cambiado poco a lo largo del tiempo?',
    options: ['Torvoneustes mexicanus', 'Maledictosuchus', 'Pejelagarto'],
    correctIndex: 2,
    fact:
        'El pejelagarto pertenece a la familia Lepisosteidae, un grupo de peces primitivos que han mantenido casi la misma apariencia desde el periodo Cretácico.',
  ),
];
