class OnBoardModel {
  final String title;
  final String desc;
  final String icon;

  const OnBoardModel({
    required this.title,
    required this.desc,
    required this.icon,
  });
}

const listOnBoard = [
  OnBoardModel(
    title: 'Все задачи в одном месте',
    desc: 'Записывайте дела, покупки и планы — больше ничего не забудете',
    icon: 'assets/icons/ic_list.svg',
  ),
  OnBoardModel(
    title: 'Отмечайте выполненное',
    desc: 'Отмечайте завершённые задачи и следите за своим прогрессом',
    icon: 'assets/icons/ic_check.svg',
  ),
  OnBoardModel(
    title: 'Начните планировать',
    desc: 'Добавьте первую задачу кнопкой + и следите, как растёт ваш прогресс',
    icon: 'assets/icons/ic_calendar.svg',
  ),
];
