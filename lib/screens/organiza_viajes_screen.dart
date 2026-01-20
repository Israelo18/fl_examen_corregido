import 'package:fl_examen_corregido/theme/app_theme.dart';
import 'package:flutter/material.dart';

class OrganizaViajesScreen extends StatelessWidget {
  const OrganizaViajesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    EdgeInsets cardPadding = EdgeInsets.all(40);
    Color cardColor = Colors.white;
    Color textColor = Colors.grey;
    return Scaffold(
      appBar: AppBar(
        title: Image.network(
          "https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Logo_iberia_2013.png/1200px-Logo_iberia_2013.png",
          height: 80,
        ),
        backgroundColor: Colors.white,
        leading: BackButton(color: Colors.black),
      ),
      backgroundColor: Colors.grey,
      body: Center(
        child: GridView.count(
          primary: false,
          padding: EdgeInsets.all(20),
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          crossAxisCount: 2,
          children: [
            Container(
              padding: cardPadding,
              color: cardColor,
              child: Column(
                children: [
                  Icon(Icons.abc),
                  SizedBox(height: 10),
                  Text("Prensa Digital"),
                  SizedBox(height: 10),
                  Text(
                    "Tus periódicos y revistas favoritos",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: textColor
                    )
                  )
                ],
              )
            ),
            Container(
              padding: cardPadding,
              color: cardColor,
              child: Column(
                children: [
                  Icon(
                    Icons.chat_bubble,
                    color: AppTheme.primary,
                  ),
                  SizedBox(height: 10),
                  Text("iBot"),
                  SizedBox(height: 10),
                  Text(
                    "Tu asistente virtual, ¿en qué puedo ayudarte?",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: textColor
                    )
                  )
                ],
              )
            ),
            Container(
              padding: cardPadding,
              color: cardColor,
              child: Column(
                children: [
                  Icon(
                    Icons.hotel,
                    color: AppTheme.primary,
                  ),
                  SizedBox(height: 10),
                  Text("Hoteles"),
                  SizedBox(height: 10),
                  Text(
                    "Encuentra la major opción y descansa",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: textColor
                    )
                  )
                ],
              )
            ),
            Container(
              padding: cardPadding,
              color: cardColor,
              child: Column(
                children: [
                  Icon(
                    Icons.directions_car,
                    color: AppTheme.primary,
                  ),
                  SizedBox(height: 10),
                  Text("Coches"),
                  SizedBox(height: 10),
                  Text(
                    "Desplázate con total libertad",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: textColor
                    )
                  )
                ],
              )
            ),
            Container(
              padding: cardPadding,
              color: cardColor,
              child: Column(
                children: [
                  Icon(
                    Icons.credit_card,
                    color: AppTheme.primary,
                  ),
                  SizedBox(height: 10),
                  Text("Tarjetas de embarque"),
                  SizedBox(height: 10),
                  Text(
                    "Todas sus tarjetas en un solo lugar",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: textColor
                    )
                  )
                ],
              )
            ),
            Container(
              padding: cardPadding,
              color: cardColor,
              child: Column(
                children: [
                  Icon(Icons.abc),
                  SizedBox(height: 10),
                  Text("BoB"),
                  SizedBox(height: 10),
                  Text(
                    "Recogida de equipaje a domicilio",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey
                    )
                  )
                ],
              )
            ),
          ],
        ),
      ),
    );
  }
}