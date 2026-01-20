import 'package:fl_examen_corregido/routes/app_routes.dart';
import 'package:flutter/material.dart';

class ListViewScreen extends StatelessWidget {
  const ListViewScreen({Key? key}) : super(key: key);

  final options = const [
    'RESERVAS',
    'ORGANIZA TU VIAJE',
    'ESPACIOS CULTURALES',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("Bienvenido/a", style: TextStyle(fontSize: 20)),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                Icons.supervised_user_circle_outlined,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
      backgroundColor: Colors.grey,
      body: Center(
        child: Container(
          color: Colors.white,
          child: ListView.separated(
            itemBuilder: (context, index) => ListTile(
              leading: Icon(AppRoutes.ListViewMenuOptions[index].icon),
              trailing: Icon(AppRoutes.ListViewMenuOptions[index].trailing),
              title: Text(AppRoutes.ListViewMenuOptions[index].name),
              onTap: () {              
                if (AppRoutes.ListViewMenuOptions[index].name == "RESERVAS") {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text("Aviso"),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("El sistema de reservas está deshabilitado en estos momentos"),
                          SizedBox(height: 20),
                          Image.network("https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Logo_iberia_2013.png/1200px-Logo_iberia_2013.png")
                        ],
                      ),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(context), child: Text("Aceptar")),
                      ],
                    ),
                  );
                } else {
                  Navigator.pushNamed(context, AppRoutes.ListViewMenuOptions[index].route.toString());
                }
              },
            ),
            separatorBuilder: (context, index) => const Divider(),
            itemCount: options.length,
          ),
        ),
      ),
    );
  }
}
