class TarotCard {
  final int id;
  final String? image;
  final String name;
  final String meaning;
  final String vibe;
  final String lifeContext;

  const TarotCard({
    required this.id,
    required this.name,
    required this.meaning,
    required this.vibe,
    required this.lifeContext,
    this.image,
  });
}

const List<TarotCard> majorArcana = [
  TarotCard(
    id: 0,
    name: "The Intern",
    meaning: "Новые начинания, неопытность, смелость.",
    vibe: "Не знает, что так нельзя, поэтому иногда побеждает.",
    lifeContext: "Начинай путь, даже если пока ничего не понимаешь.",
  ),

  TarotCard(
    id: 1,
    name: "The Architect",
    meaning: "Замысел, мастерство, создание системы.",
    vibe: "Уже придумал диаграмму для проблемы, о которой ты ещё не знаешь.",
    lifeContext: "Пора строить фундамент, а не чинить последствия.",
  ),

  TarotCard(
    id: 2,
    name: "The Rubber Duck",
    meaning: "Осознание, поиск ответа внутри себя.",
    vibe: "Молчит, но каким-то образом знает решение.",
    lifeContext: "Ответ ближе, чем кажется.",
  ),

  TarotCard(
    id: 3,
    name: "The Team Lead",
    meaning: "Поддержка, ответственность, руководство.",
    vibe: "Тушит пожары ещё до того, как их заметили остальные.",
    lifeContext: "Возьми ситуацию под контроль.",
  ),

  TarotCard(
    id: 4,
    name: "The Manager",
    meaning: "Порядок, структура, организация.",
    vibe: "Способен превратить хаос в таблицу.",
    lifeContext: "Нужны дисциплина и план.",
  ),

  TarotCard(
    id: 5,
    name: "The Senior",
    meaning: "Опыт, знания, наставничество.",
    vibe: "Уже видел эту ошибку в 2017, 2019 и 2022 году.",
    lifeContext: "Опирайся на опыт, свой или чужой.",
  ),

  TarotCard(
    id: 6,
    name: "The Offer",
    meaning: "Выбор, возможности, новые перспективы.",
    vibe: "То самое письмо, которое открывают дрожащими руками.",
    lifeContext: "Перед тобой важное решение.",
  ),

  TarotCard(
    id: 7,
    name: "The Deploy",
    meaning: "Движение вперёд, реализация.",
    vibe: "Назад пути уже нет.",
    lifeContext: "Пора действовать.",
  ),

  TarotCard(
    id: 8,
    name: "The Debugger",
    meaning: "Терпение, внимательность, внутренний контроль.",
    vibe: "Смотрит в лог пять часов и внезапно находит проблему.",
    lifeContext: "Не спеши, детали важны.",
  ),

  TarotCard(
    id: 9,
    name: "The Side Project",
    meaning: "Поиск себя, эксперименты, свобода.",
    vibe: "Начат ради интереса, закончится неизвестно когда.",
    lifeContext: "Исследуй новые возможности.",
  ),

  TarotCard(
    id: 10,
    name: "The Random Bug",
    meaning: "Неожиданности, перемены, случайности.",
    vibe: "Работало вчера. Почему не работает сегодня никто не знает.",
    lifeContext: "Будь готов адаптироваться.",
  ),

  TarotCard(
    id: 11,
    name: "The Code Review",
    meaning: "Справедливость, оценка, обратная связь.",
    vibe: "Твои решения будут внимательно рассмотрены.",
    lifeContext: "Пришло время посмотреть правде в глаза.",
  ),

  TarotCard(
    id: 12,
    name: "The Waiting",
    meaning: "Пауза, ожидание, переосмысление.",
    vibe: "Крутится спиннер судьбы.",
    lifeContext: "Сейчас важнее наблюдать, чем действовать.",
  ),

  TarotCard(
    id: 13,
    name: "The Refactor",
    meaning: "Трансформация, обновление, перерождение.",
    vibe: "Выглядит страшно, но дальше станет лучше.",
    lifeContext: "Старый подход пора оставить.",
  ),

  TarotCard(
    id: 14,
    name: "The Balance",
    meaning: "Гармония, умеренность, стабильность.",
    vibe: "Редкий момент, когда всё работает одновременно.",
    lifeContext: "Не впадай в крайности.",
  ),

  TarotCard(
    id: 15,
    name: "The Technical Debt",
    meaning: "Зависимости, ограничения, последствия.",
    vibe: "Прошлое пришло за оплатой.",
    lifeContext: "Игнорируемые проблемы больше не получится откладывать.",
  ),

  TarotCard(
    id: 16,
    name: "The Production Incident",
    meaning: "Кризис, разрушение иллюзий, резкие перемены.",
    vibe: "Пятница. Вечер. Телефон начинает звонить.",
    lifeContext: "Старая конструкция больше не работает.",
  ),

  TarotCard(
    id: 17,
    name: "The Open Source",
    meaning: "Надежда, помощь, сообщество.",
    vibe: "Кто-то уже столкнулся с этой проблемой до тебя.",
    lifeContext: "Не бойся принимать помощь.",
  ),

  TarotCard(
    id: 18,
    name: "The Impostor Syndrome",
    meaning: "Сомнения, страхи, иллюзии.",
    vibe: "Все считают тебя компетентным. Ты подозреваешь заговор.",
    lifeContext: "Не все мысли соответствуют реальности.",
  ),

  TarotCard(
    id: 19,
    name: "The Success",
    meaning: "Ясность, радость, достижение цели.",
    vibe: "Тот самый редкий день, когда всё получилось.",
    lifeContext: "Результат уже близко.",
  ),

  TarotCard(
    id: 20,
    name: "The Performance Review",
    meaning: "Итоги, оценка, выводы.",
    vibe: "Настало время отвечать за принятые решения.",
    lifeContext: "Оглянись назад и сделай выводы.",
  ),

  TarotCard(
    id: 21,
    name: "The Merge",
    meaning: "Завершение, интеграция, достижение целостности.",
    vibe: "Все конфликты решены. Почти.",
    lifeContext: "Один этап завершён, начинается следующий.",
  ),
];
