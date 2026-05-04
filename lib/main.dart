import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BMIcalculator(),
    );
  }
}

class BMIcalculator extends StatefulWidget {
  const BMIcalculator({super.key});

  @override
  State<BMIcalculator> createState() => _BMIcalculatorState();
}

class _BMIcalculatorState extends State<BMIcalculator> {
  var wtController = TextEditingController();
  var htController = TextEditingController();
  var result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'BMI Calculator',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: Container(
        child: Center(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 50),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: wtController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    label: Text('Enter Your Weight(in Kg)'),
                    prefixIcon: Icon(Icons.line_weight_outlined),
                  ),
                ),
                SizedBox(height: 19),
                TextField(
                  controller: htController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    label: Text('Enter Your Height(in Cm)'),
                    prefixIcon: Icon(Icons.height_outlined),
                  ),
                ),
                SizedBox(height: 19),
                ElevatedButton(
                  onPressed: () {
                    var wt = wtController.text.toString();
                    var ht = htController.text.toString();
                    if (wt != "" && ht != "") {
                      var iwt = double.parse(wt);
                      var iht = double.parse(ht);
                      var tmeter = iht / 100;

                      var bmi = iwt / (tmeter * tmeter);

                      var status = "";
                      if (bmi > 25) {
                        status = "Overweight";
                      } else if (bmi < 18.5) {
                        status = "Underweight";
                      } else {
                        status = "Healthy";
                      }
                      setState(() {
                        result =
                            "Your BMI is: ${bmi.toStringAsFixed(2)} \n $status";
                      });
                    } else {
                      setState(() {
                        result = "Please fill all fields!";
                      });
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: Text('Calulate', style: TextStyle(fontSize: 16)),
                ),
                SizedBox(height: 15),
                Text('Result: ${result}', style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
