import 'package:fl_examen_corregido/theme/app_theme.dart';
import 'package:fl_examen_corregido/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {

    final Map<String, String> formValues = {
    'email': 'email@gmail.com',
    'password': '123456',
    };

    return Scaffold(
      backgroundColor: AppTheme.primary,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image(image: AssetImage("assets/iberia.jpg")),
            Text(
              "Hola, te damos la bienvenida a Iberia",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 50,
                fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(height: 40),
            Text(
              "INICIAR SESIÓN",
              style: TextStyle(
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.symmetric(horizontal: 20.0),
              height: 330,
              decoration: BoxDecoration(color: Colors.white),
                child: Center(
                  child: Column(
                    children: [
                      CustomTextFormField(
                        hintText: "Email o Número Iberia Club",
                        keyboardType: TextInputType.emailAddress,
                        formProperty: "email",
                        formValues: formValues,
                      ),
                      CustomTextFormField(
                        obscureText: _obscureText,
                        hintText: "Contraseña",
                        formProperty: "password",
                        formValues: formValues,
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _obscureText = !_obscureText;
                            });
                          },
                          icon: Icon(
                            Icons.remove_red_eye_outlined,
                            color: AppTheme.primary,
                          )
                        ),
                      ),
                      SizedBox(height: 25),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 80), 
                          shape: BeveledRectangleBorder(),
                          foregroundColor: Colors.white,
                          backgroundColor: AppTheme.primary,
                        ),
                        onPressed: () {},
                        child: Text("Iniciar sesión"),                 
                      ),
                      SizedBox(height: 25),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "¿Has olvidado tu contraseña?",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.bold
                          ),
                        )
                      )
                    ],
                  ),
                ),
            ),
            SizedBox(height: 12),
            TextButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, 'list');
              }, 
              label: Text(
                "Continuar como invitado",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              icon: Icon(
                Icons.arrow_circle_right_rounded,
                color: Colors.white,
              ),
              iconAlignment: IconAlignment.end,
            ),
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.all(40),
              width: 460,
              height: 210,
              decoration: BoxDecoration(color: Colors.white),
              child: Column(
                children: [
                  Icon(
                    Icons.person,
                    color: AppTheme.primary,
                  ),
                  Text(
                    "¿Quieres disfrutar disfrutar de las ventajas de pertenecer a Iberia?",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                    ),
                  ),
                  SizedBox(height: 12),
                  TextButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, 'register');
                    },
                    label: Text(
                      "Regístrate",
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),
                    icon: Icon(
                      Icons.arrow_forward_ios,
                      color: AppTheme.primary,
                      ),
                    iconAlignment: IconAlignment.end,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}