import 'package:fl_examen_corregido/models/listview_option.dart';
import 'package:fl_examen_corregido/models/menu_option.dart';
import 'package:fl_examen_corregido/screens/screens.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static const initialRoute = 'home';

  static final MenuOptions = <MenuOption>[
    MenuOption(
      route: 'home',
      name: 'HomeScreen',
      screen: const HomeScreen(),
    ),
    MenuOption(
      route: "register", 
      name: "RegisterScreen", 
      screen: const RegisterScreen()
    ),
    MenuOption(
      route: "list", 
      name: "ListViewScreen", 
      screen: const ListViewScreen()
    ),
    MenuOption(
      route: "organiza", 
      name: "OrganizaViajesScreen", 
      screen: const OrganizaViajesScreen()
    ),
    MenuOption(
      route: "espacios", 
      name: "EspaciosScreen", 
      screen: const EspaciosScreen()
    )
  ];

  static final ListViewMenuOptions = <ListViewOption>[
    ListViewOption(
      route: 'reservas',
      icon: Icons.directions_bus_filled_outlined,
      trailing: Icons.arrow_forward,
      name: 'RESERVAS',
      screen: const ListViewScreen(),
    ),
    ListViewOption(
      route: "organiza",
      icon: Icons.factory_outlined,
      trailing: Icons.arrow_forward,
      name: "ORGANIZA TU VIAJE", 
      screen: const OrganizaViajesScreen()
    ),
    ListViewOption(
      route: "espacios",
      icon: Icons.museum_outlined,
      trailing: Icons.arrow_forward,
      name: "ESPACIOS CULTURALES", 
      screen: const EspaciosScreen()
    )
  ];

  static Map<String, Widget Function(BuildContext)> getAppRoutes() {
    Map<String, Widget Function(BuildContext)> appRoutes = {};

    for (final option in MenuOptions) {
      appRoutes.addAll({option.route: (BuildContext context) => option.screen});
    }

    return appRoutes;
  }

  static Map<String, Widget Function(BuildContext)> getListViewRoutes() {
    Map<String, Widget Function(BuildContext)> appRoutes = {};

    for (final option in ListViewMenuOptions) {
      appRoutes.addAll({option.route: (BuildContext context) => option.screen});
    }

    return appRoutes;
  }

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    return MaterialPageRoute(builder: (context) => HomeScreen());
  }
}