import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String numero = '0';
  double primeiroNumero = 0.0;
  String operacao = '';

  void calcula(String tecla){
    switch(tecla){
      case '0':
      case '1':
      case '2':
      case '3':
      case '4':
      case '5':
      case '6':
      case '7':
      case '8':
      case '9':
      case ',':
        setState(() {
          numero += tecla;
          numero = numero.replaceAll(',', '.');
          if(numero.contains('.')){

          } else{
            int numeroInt = int.parse(numero);
            numero = numeroInt.toString();
          }
          numero = numero.replaceAll('.', ',');
        });
        break;

      case '+':
      case '-':
      case 'X':
      case '/':
        operacao = tecla;
        numero = numero.replaceAll(',', '.');
        primeiroNumero = double.parse(numero);
        numero = numero.replaceAll('.', ',');
        numero = '0';
        break;

      case '=':
        double resultado = 0.0;
        if(operacao == '+'){
          numero = numero.replaceAll(',', '.');
          resultado = primeiroNumero + double.parse(numero);
          numero = numero.replaceAll('.', ',');
        } else if(operacao == '-'){
          numero = numero.replaceAll(',', '.');
          resultado = primeiroNumero - double.parse(numero);
          numero = numero.replaceAll('.', ',');
        } else if(operacao == 'X'){
          numero = numero.replaceAll(',', '.');
          resultado = primeiroNumero * double.parse(numero);
          numero = numero.replaceAll('.', ',');
        } else if(operacao == '/'){
            if(double.parse(numero)*1 == 0){
              return;
            } else{
              numero = numero.replaceAll(',', '.');
              resultado = primeiroNumero / double.parse(numero);
              numero = numero.replaceAll('.', ',');
            }
        }

        String resultadoString = resultado.toStringAsFixed(1);
        List <String> resultadoPartes = resultadoString.split('.');

        if(int.parse(resultadoPartes[1])*1 == 0){
          int resultadoInt = int.parse(resultadoPartes[0]);
          setState(() {
            numero = resultadoInt.toString();
          });
        } else {
          double resultadoDouble = resultado;
          setState(() {
            numero = resultadoDouble.toString();
          });
        }
        
        break;

      case 'AC':
        setState(() {
          numero = '0';
        });
        break;

      case '<X':
        if(numero.isNotEmpty){
          setState(() {
            numero = numero.substring(0, numero.length - 1);
          });
        }
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Center(
            child: Text(
              'Calculadora',
              style: TextStyle(
                fontSize: 40,
                color: Colors.white
              ),
            ),
          ),
          backgroundColor: Colors.blue,
        ),
        body: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  color: Colors.grey,
                  width: MediaQuery.of(context).size.width,
                  alignment: Alignment.centerRight,
                  child: Text(
                    numero, 
                    style: TextStyle(
                      fontSize: 72
                    ),
                  ),
                ) 
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () => calcula('AC'),
                  child: Text('AC', style: TextStyle(fontSize: 48),)),
                Text(''),
                Text(''),
                GestureDetector(
                  onTap: () => calcula('<X'),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white
                    ),
                    child: Image.asset('images/apagar.png'),
                  ) 
                )       
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () => calcula('7'),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('7', style: TextStyle(fontSize: 48),)),
                  ),  
                GestureDetector(
                  onTap: () => calcula('8'),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('8', style: TextStyle(fontSize: 48),)),
                  ),  
                GestureDetector(
                  onTap: () => calcula('9'),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('9', style: TextStyle(fontSize: 48),)),
                  ),  
                GestureDetector(
                  onTap: () => calcula('/'),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: Text('/', style: TextStyle(fontSize: 40, color: Colors.white),)),
                )
              ],
            ),
            Text(''),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () => calcula('4'),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('4', style: TextStyle(fontSize: 48),)),
                  ), 
                GestureDetector(
                  onTap: () => calcula('5'),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('5', style: TextStyle(fontSize: 48),)),
                  ),
                GestureDetector(
                  onTap: () => calcula('6'),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('6', style: TextStyle(fontSize: 48),)),
                  ),  
                GestureDetector(
                  onTap: () => calcula('X'),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: Text('X', style: TextStyle(fontSize: 43, color: Colors.white),)),
                  )
              ],
            ),
            Text(''),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () => calcula('1'),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('1', style: TextStyle(fontSize: 48),)),
                  ),            
                GestureDetector(
                  onTap: () => calcula('2'),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('2', style: TextStyle(fontSize: 48),)),
                  ), 
                GestureDetector(
                  onTap: () => calcula('3'),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('3', style: TextStyle(fontSize: 48),)),
                  ),
                GestureDetector(
                  onTap: () => calcula('-'),
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: Text('-', style: TextStyle(fontSize: 40, color: Colors.white),),
                    )
                  )
                ),
              ],
            ),
            Text(''),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () => calcula('0'),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('0', style: TextStyle(fontSize: 48),)),
                  ),       
                GestureDetector(
                  onTap: () => calcula(','),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(',', style: TextStyle(fontSize: 48, color: Colors.white),)),
                  ),         
                GestureDetector(
                  onTap: () => calcula('='),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('=', style: TextStyle(fontSize: 48, color: Colors.white),)),
                  ),  
                GestureDetector(
                  onTap: () => calcula('+'),
                  child: Container(
                    width: 60,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: Text('+', style: TextStyle(fontSize: 40, color: Colors.white),),
                  )              
                ),        
                
              ],
            ),
          ],
        ),
      ),
    );
  }
}