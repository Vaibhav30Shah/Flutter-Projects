String _path = 'assets/images';

class Menu {
  Menu({required this.title, required this.logo});
  String title;
  String logo;

  static List<Menu> menuItems = [
    Menu(title: 'All competitions', logo: '$_path/trophy.png'),
    Menu(title: 'Test Match', logo: '$_path/trophy.png'),
    Menu(title: 'ODI', logo: '$_path/trophy.png'),
  ];
}
