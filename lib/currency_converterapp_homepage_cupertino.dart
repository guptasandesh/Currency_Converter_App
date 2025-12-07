import 'package:flutter/cupertino.dart';

class CupertinoOne extends StatefulWidget {
  const CupertinoOne({super.key});

  @override
  State<CupertinoOne> createState() => _CupertinoOneState();
}

class _CupertinoOneState extends State<CupertinoOne> {
   double result = 0;
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
     void convert (){
      setState(() {
        result = double.parse(controller.text) * 86;
      });
    }
     return CupertinoPageScaffold(
      backgroundColor: Color.fromARGB(255, 80, 184, 248),
      navigationBar: CupertinoNavigationBar(
        middle: Text(
          "Currency Converter",
          style: TextStyle(
            color: CupertinoColors.black,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
          ),
        backgroundColor: Color.fromARGB(255, 80, 184, 248),
      ),

      child: Center(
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
              child: CupertinoTextField(
                controller: controller,
                style: TextStyle(
                  color: Color.fromARGB(255, 0, 0, 0),
                ),
                placeholder: "Enter the amount in USD",
                prefix: Icon(CupertinoIcons.money_dollar_circle),
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  border: Border.all(),
                  borderRadius: BorderRadius.all(Radius.circular(100)),
                ),
                keyboardType: TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: CupertinoButton(
                onPressed: convert,
                color: CupertinoColors.black,
                child: Text("Convert"),
                ),
            )
          ],
        ),
      ),
    );
  }
}