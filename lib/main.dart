import 'package:flutter/material.dart';

void main() {
  runApp(CalculadoraSumaApp());
}

class CalculadoraSumaApp extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora basica',
      home: CalculadoraUI(),
    );
  }
}

class CalculadoraUI extends StatefulWidget{
  @override
  _CalculadoraUIState createState() => _CalculadoraUIState();
}

class _CalculadoraUIState extends State<CalculadoraUI> {
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();
  double resultado = 0;

  void sumar(){
    setState(() { 
      double a = double.tryParse(num1Controller.text) ?? 0;
      double b = double.tryParse(num2Controller.text) ?? 0;
      resultado = a + b;
    });
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text('Suma con layouts'),
        backgroundColor: Colors.blueAccent ,
      ),
      body: Padding(padding: const EdgeInsets.all(20.0),
      child: Column(
        //Layout Principal: Organizacion Vertical
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Calculadora Basica',
            style: TextStyle(fontSize: 26.0, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 30),
          Row(
            //layaut secundario: Organiza horizontalmente los TextField
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: TextField(
                  controller: num1Controller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Numero 1',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(width: 10,),
              Expanded(child: TextField(
                controller: num2Controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Numero 2',
                  border: OutlineInputBorder(),
                ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: sumar,
                child: Text('Sumar')
              ),
              Icon(
                Icons.favorite,
                color: Colors.amber,
                size: 30.0,
              ),
              SizedBox(width: 15.0,),
            ],
          ),
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.blue[35],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              'Resultado: $resultado',
              style: TextStyle(fontSize: 20.0),
            ),
          )
        ],
      ),
      ),
    );
  }
}