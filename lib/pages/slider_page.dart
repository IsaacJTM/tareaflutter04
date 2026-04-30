import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SliderPage extends StatefulWidget {
  @override
  State<SliderPage> createState() => _SliderPageState();
}

class _SliderPageState extends State<SliderPage> {
  double variable = 5;
  bool isActive = false;
  bool isActiveSub = false;
  bool isActiveTac = false;
  double textSize = 13;
  double rojo = 50;
  double verde = 67;
  double azul = 133; 


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Slider Page"), backgroundColor: Colors.green[300], elevation: 2,),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.green)
              ),
              child: Text(
                "La noche está estrellada,y tiritan, azules, los astros, a lo lejos", 
                style: TextStyle(
                  fontSize: textSize,
                  color: Color.fromRGBO(
                    rojo.toInt(), 
                    verde.toInt(), 
                    azul.toInt(), 
                    1),
                  decoration: TextDecoration.combine([
                    if(isActive) TextDecoration.lineThrough,
                    if(isActiveSub) TextDecoration.underline,
                    if(isActiveTac) TextDecoration.overline
                  ]),
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 23,),
            Container(
              alignment: Alignment.centerLeft,
              child: Text("⭐ Tamaño del texto", style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                  fontWeight: FontWeight(650),
                ),
              ),
            ),
            Slider(
              min: 10,
              max: 30,
              activeColor: Colors.blueGrey[400],
              value: textSize, onChanged: (double v){
                setState(() => textSize = v);
              },
            ),
            _slidersText("🔴 Rojo", rojo, Colors.red,(value) => setState(() => rojo = value)),
            _slidersText("🟢 Verde", verde, Colors.green,(value) => setState(() => verde = value)),
            _slidersText("🔵 Azul", azul, Colors.blue,(value) => setState(() => azul = value)),
            _Checbox(isActiveTac, "Línea arriba",Icons.text_increase_rounded, (valorCheck) => setState(() => isActiveTac = valorCheck!)),
            _Checbox(isActiveSub,"Subrayado", Icons.text_format_outlined, (valorCheck) => setState(() => isActiveSub = valorCheck!)),
            _Checbox(isActive,"Tachado",Icons.text_decrease, (valorCheck) => setState(() => isActive = valorCheck!)),
          ],
        ),
      ),
    );
  }
}


Widget _slidersText(String texto, double valor,Color color, ValueChanged<double> onChanged){
  return Column(
    children: [
        Container(
              alignment: Alignment.centerLeft,
              child: Text(texto, 
              style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                  fontWeight: FontWeight(650),
                ),
              ),
            ),
            Slider(
              min: 0,
              max: 255,
              activeColor: color,
              value: valor, 
              onChanged: onChanged,
            )
    ],
  );
}

Widget _Checbox(bool isActive,String texto, IconData icons, ValueChanged<bool?> onChanged){
  return  CheckboxListTile(
              // tileColor: Colors.red,
              value: isActive,
              title: Text(texto, 
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
              secondary: Icon(
                icons,
              ), //Espacio a la izquierda del título y subtítulo
              activeColor: Colors.white, //Color del checkbox
              checkColor: Colors.blue, //Color de la check
              controlAffinity: ListTileControlAffinity
                  .leading, //para que el checkbox aparezca a la izquierda
              contentPadding: EdgeInsets.all(4),
              //selected: isActive, //marcar visualmente todo el widget
              dense: true, //se vuelve mas compacto
              // onChanged: null, //sirve para inabilitar el chebox y tile
              onChanged: onChanged,
            );
}