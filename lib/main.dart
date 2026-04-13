import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: MyApp(name:"Teknik Informatika", year: 2026),
    ),
  );
}

// stateless
class MyApp extends StatelessWidget{
  // inisialisasi variable
  final String name;
  final int year;

  // constructor/ tempat untuk menerima data dari variable
  MyApp({required this.name, required this.year});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pertemuan 4'),
        backgroundColor: Colors.blueAccent,
      ),
      body: NumberScreen(),
    );
  }
}

class NumberScreen extends StatefulWidget{
  @override
  // inisialisasi state
  _NumberScreenState createState() => _NumberScreenState();
}

// class state(logic dan data)
class _NumberScreenState extends State<NumberScreen>{
  String name = 'Produk Pertama';
  String imageUrl = 'https://picsum.photos/200/300';
  int qty = 1;
  String price = 'Rp. 10000';
  String totalprice = 'Rp. 10000';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    flex: 20,
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          name,
                          style: TextStyle(fontWeight: .bold, fontSize: 16),
                        ),
                        Image.network(
                          imageUrl,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                        Text(
                          price,
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                        ),
                        Text(
                          'Total: $totalprice',
                          style: TextStyle(fontSize: 14)
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.remove),
                          onPressed: () {
                            setState(() {
                              if (qty > 0) {
                              qty--;
                              totalprice = 'Rp. ${qty * 10000}';
                              }
                            });
                          }
                        ),
                        Text(qty.toString()),
                        IconButton(
                          icon: Icon(Icons.add),
                          onPressed: () {
                            setState(() {
                              qty++;
                              totalprice = 'Rp. ${qty * 10000}';
                            });
                          }
                        ),
                      ],
                    ),
                  )
                ],
              ),
            )
          ),
        ],
      ),
    );
  }
}