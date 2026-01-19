import 'package:flutter/material.dart';
import 'result_page.dart';

class CurrenyConverterPagee extends StatefulWidget {
  const CurrenyConverterPagee({super.key});

  @override
  State<CurrenyConverterPagee> createState() {
    return _CurrenyConverterPageeState();
  }
}

class _CurrenyConverterPageeState extends State<CurrenyConverterPagee> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(214, 4, 4, 4),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text(
          "Currency Converter",
          style: TextStyle(color: Colors.white, fontSize: 40),
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Padding(
              padding: const EdgeInsets.all(30.0),
              child: TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 247, 246, 248),
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color.fromARGB(255, 6, 16, 6),
                  hintText: "Enter USD amount",
                  hintStyle: const TextStyle(
                    fontSize: 22,
                    color: Color.fromARGB(255, 3, 111, 7),
                  ),
                  prefixIcon: const Icon(Icons.monetization_on, size: 35),
                  prefixIconColor: const Color.fromARGB(255, 5, 89, 2),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: const BorderSide(color: Colors.deepOrange, width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: const BorderSide(
                      color: Colors.deepOrange,
                      width: 1,
                    ),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(30.0),
              child: ElevatedButton(
                onPressed: () {
                  final usdText = _controller.text;

                  if (usdText.isEmpty) return;

                  final double inrValue = double.parse(usdText) * 82;

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResultPage(amount: inrValue),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(220, 182, 157, 157),
                  minimumSize: const Size(double.infinity, 54),
                  elevation: 11,
                  shadowColor: Colors.orangeAccent,
                ),
                child: const Text(
                  "CONVERT",
                  style: TextStyle(fontSize: 30, color: Colors.tealAccent),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}






/*

class CurrrencyConverterMaterialPage extends StatelessWidget {
  const CurrrencyConverterMaterialPage({super.key});

  @override
  Widget build(BuildContext context) {
    double result = 0;
    final TextEditingController _controller = TextEditingController();
    return Scaffold(
      backgroundColor: const Color.fromARGB(214, 4, 4, 4),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          "Currency Converter",
          style: TextStyle(color: Colors.white, fontSize: 50),
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              result.toString(),
              style: TextStyle(
                fontSize: 45,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 248, 245, 245),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(30.0),
              child: TextField(
                controller: _controller,
      
                //showCursor: true,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 247, 246, 248),
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color.fromARGB(255, 6, 16, 6),
                  hintText: "Please enter the amount in USD",
                  hintStyle: TextStyle(
                    fontSize: 25,
                    color: const Color.fromARGB(255, 3, 111, 7),
                  ),
                  prefixIcon: Icon(Icons.monetization_on, size: 35),
                  prefixIconColor: const Color.fromARGB(255, 5, 89, 2),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide(color: Colors.deepOrange, width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide(
                      color: Colors.deepOrange,
                      width: 1,
                      strokeAlign: BorderSide.strokeAlignOutside,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(30.0),
              child: ElevatedButton(
                
                onPressed: () {
                  result= double.parse(_controller.text) * 82;
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(220, 182, 157, 157),
                  minimumSize: Size(double.infinity, 54),
                  elevation: 11,
                  shadowColor: Colors.orangeAccent,
                ),
                child: Text(
                  "CONVERT",
                  style: TextStyle(fontSize: 30, color: Colors.tealAccent),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


*/


















// 10 . 41 min ( const )