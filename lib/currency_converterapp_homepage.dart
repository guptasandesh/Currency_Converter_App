import 'package:flutter/material.dart';

class HomePagee extends StatefulWidget{
  const HomePagee({super.key});

  @override
  State createState() => _HomePageState();
}

class _HomePageState extends State {
  double result = 0;
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context){
    void convert (){
      setState(() {
        result = double.parse(controller.text) * 86;
      });
    }
      final border = OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 80, 184, 248),
                  ),
                  borderRadius: BorderRadius.circular(100),
                );

      return Scaffold(
      backgroundColor: Color.fromARGB(255, 80, 184, 248),
      appBar: AppBar(
        title: Text(
          "Currency Converter",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
          ),
        backgroundColor: Color.fromARGB(255, 80, 184, 248),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "INR: ${result.toString()}",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color:Color.fromARGB(255, 255, 255, 255),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: TextField(
                controller: controller,
                style: TextStyle(
                  color: Color.fromARGB(255, 0, 0, 0),
                ),
                decoration: InputDecoration(
                  hintText: "Enter the amount in USD",
                  hintStyle: TextStyle(
                    color: Color.fromARGB(180, 0, 0, 0),
                  ),
                  prefixIcon: Icon(Icons.monetization_on_rounded),
                  prefixIconColor: Color.fromARGB(180, 0, 0, 0),
                  filled: true,
                  fillColor: Colors.white,
                  focusedBorder: border,
                  enabledBorder: border,
                ),
                keyboardType: TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: TextButton(
                onPressed: convert,
                style: TextButton.styleFrom(
                  elevation: 5,
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black,
                  fixedSize: Size(100, 50),
                ),
                child: Text("Convert"),
                ),
            )
          ],
        ),
      ),
    );
  }
}
    