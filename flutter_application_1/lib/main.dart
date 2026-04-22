import 'package:flutter/material.dart';
import 'Page2.dart';

void main() =>
    runApp(MaterialApp(debugShowCheckedModeBanner: false, home: Home()));

class Home extends StatelessWidget {
  const Home({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.shortestSide,
              padding: EdgeInsets.all(20.0),
              alignment: Alignment.center,
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                color: Color.fromRGBO(237, 240, 242, 1),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget> [
                      CircleAvatar(
                        radius: 100.0,
                        backgroundImage: AssetImage('images/fotoprofil.png'),
                      ),
                      
                      Text(
                        'Nikeisha bilqis j',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 18, color: Colors.black)
                          ),
                      Text("Vocational High scholl student at SMK Wikrama Bogor",
                       textAlign: TextAlign.center,
                       style: TextStyle(fontSize: 16, color: Color.fromARGB(248, 0, 8, 11)),
                    
                       ),
                       TextButton(onPressed:(){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Page2()));
                       },child:Text('see more')),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    
  }
}