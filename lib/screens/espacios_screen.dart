import 'package:flutter/material.dart';

class EspaciosScreen extends StatelessWidget {
  const EspaciosScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.network(
          "https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Logo_iberia_2013.png/1200px-Logo_iberia_2013.png",
          height: 80,
        ),
        backgroundColor: Colors.white,
        leading: BackButton(color: Colors.black)
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              "Espacios culturales que no te puedes perder",
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Image.network(
                    "https://img.3cat.cat/multimedia/jpg/2/3/1765034087932_670.jpg",
                    height: 200,
                    width: 50,
                    fit: BoxFit.cover
                  ),
                ),
                Expanded(
                  child: Image.network(
                    "https://img.3cat.cat/multimedia/jpg/2/3/1765034087932_670.jpg",
                    height: 200,
                    width: 50,
                    fit: BoxFit.cover
                  ),
                )
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Image.network(
                    "https://img.3cat.cat/multimedia/jpg/2/3/1765034087932_670.jpg",
                    height: 200,
                    width: 50,
                    fit: BoxFit.cover
                  ),
                ),
                Expanded(
                  child: Image.network(
                    "https://img.3cat.cat/multimedia/jpg/2/3/1765034087932_670.jpg",
                    height: 200,
                    width: 50,
                    fit: BoxFit.cover
                  ),
                )
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Image.network(
                    "https://cdn-imgix.headout.com/media/images/8af635e27651f52ae68e5fa5a6c6fea3-Doge%20Palace.jpg",
                    height: 200,
                    width: 100,
                    fit: BoxFit.cover
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}