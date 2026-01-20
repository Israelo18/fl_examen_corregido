import 'package:fl_examen_corregido/theme/app_theme.dart';
import 'package:fl_examen_corregido/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _obscureText = true;
  bool _switchValue = false;
  bool _switchValue2 = false;
  bool _switchValue3 = false;

  final myFormKey = GlobalKey<FormState>();

  final Map<String, String> formValues = {
    "email": "",
    "password": "",
    "nombre": "",
    "apellido": "",
    "apellido2": "",
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.network(
          "https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Logo_iberia_2013.png/1200px-Logo_iberia_2013.png",
          height: 80,
        ),
        backgroundColor: Colors.white,
        leading: BackButton(color: Colors.black),
      ),
      body: Form(
        key: myFormKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomTextFormField(
                hintText: "Correo electrónico",
                keyboardType: TextInputType.emailAddress,
                formProperty: "email",
                formValues: formValues,
                validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'El correo es obligatorio';
                    }
                    if (!value.contains('@')) return 'Debe contener @';
                    return null;
                }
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
                  ),
                ),
                validator: (value) {
                    return (value != null && value.length >= 6)
                        ? null
                        : 'Mínimo 6 caracteres';
                }
              ),
              CustomTextFormField(
                hintText: "Nombre",
                formProperty: "nombre",
                formValues: formValues,
                validator: (value) {
                    return (value != null && value.length >= 6)
                        ? null
                        : 'Mínimo 6 caracteres';
                }
              ),
              CustomTextFormField(
                hintText: "Primer apellido",
                formProperty: "apellido",
                formValues: formValues,
                validator: (value) {
                    return (value != null && value.length >= 6)
                        ? null
                        : 'Mínimo 6 caracteres';
                }
              ),
              CustomTextFormField(
                hintText: "Segundo apellido (opcional)",
                formProperty: "apellido2",
                formValues: formValues
              ),
              const SizedBox(height: 10),
              SwitchListTile.adaptive(
                title: Text("Tengo más de 18 años"),
                value: _switchValue,
                onChanged: (value) {
                  _switchValue = value;
                  setState(() {});
                },
              ),
              Divider(),
              const SizedBox(height: 10),
              SwitchListTile.adaptive(
                title: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: "Al registrarme acepto los "),
                      TextSpan(
                        text: "Términos y condiciones ",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: "del Programa Iberia Club y la "),
                      TextSpan(
                        text: "Política de Privacidad",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: "."),
                    ],
                  ),
                ),
                value: _switchValue2,
                onChanged: (value) {
                  _switchValue2 = value;
                  setState(() {});
                },
              ),
              Divider(),
              const SizedBox(height: 10),
              SwitchListTile.adaptive(
                title: Text(
                  "Consiento que Iberia utilice mis datos para remitirme comunicaciones diseñadas y pensadas solo para mí, de promociones de productos y/o servicios de Iberia y de los partners del programa Iberia Club, y de otras sociedades del grupo IAG.",
                ),
                value: _switchValue3,
                onChanged: (value) {
                  _switchValue3 = value;
                  setState(() {});
                },
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 80),
                  shape: BeveledRectangleBorder(),
                  foregroundColor: Colors.white,
                  backgroundColor: AppTheme.primary,
                ),
                onPressed: () {
                      FocusScope.of(context).unfocus();
          
                      if (!_switchValue || !_switchValue2) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Debes aceptar los términos y confirmar tu edad",
                            ),
                          ),
                        );
                        return;
                      }
          
                      if (!myFormKey.currentState!.validate()) {
                        print("Formulario no válido");
                        return;
                      }
          
                      myFormKey.currentState!.save();
          
                      print("Datos del registro");
                      print(formValues);
          
                      Navigator.pushReplacementNamed(context, "home");
                    },
                child: Text("Registrarte en Iberia Club"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}