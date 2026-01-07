import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: Staff_cards()
  ));
}

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String email;
  final int phone;
  

  const ProductCard({
    super.key, required this.imageUrl, required this.name, required this.email, required this.phone,
    });

  @override
  Widget build(BuildContext context) {
    return 
      Padding (
        padding: EdgeInsets.all(20),
          child: Card(
      elevation: 4,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: 200,

              child: Image(image: AssetImage(imageUrl), fit: BoxFit.cover,),
            ),
            SizedBox(width: 20,),
            Padding(
              padding: EdgeInsets.all(10),
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: TextStyle(fontSize: 30),),
                Text(email, style: TextStyle(fontSize: 20),),
                SizedBox(height: 5,),
                Row(
                  children: [
                    Text(phone.toString(), style: TextStyle(fontSize: 20),),
                    SizedBox(width: 10,),
                    Icon(Icons.phone,size: 30,)
                  ]
                    ),
                SizedBox(height: 15,),
                ElevatedButton(onPressed: () {},
                    child: Text('Написать'))
            ]))
          ],
        ),
    ));
  }
}

class Staff_cards extends StatelessWidget {
  const Staff_cards({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Наша команда', style: TextStyle(fontSize: 30),),
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(

            children: [
              ProductCard(imageUrl: 'assets/images/mbdtf.jpg', name: 'Анна Ивановна', email: 'anna@company.com', phone: 791902893),
              ProductCard(imageUrl: 'assets/images/mbdtf.jpg', name: 'Анна Ивановна', email: 'anna@company.com', phone: 791902893),
              ProductCard(imageUrl: 'assets/images/mbdtf.jpg', name: 'Анна Ивановна', email: 'anna@company.com', phone: 791902893),
            ],
          ),
          Column(

            children: [
              ProductCard(imageUrl: 'assets/images/mbdtf.jpg', name: 'Анна Ивановна', email: 'anna@company.com', phone: 791902893),
              ProductCard(imageUrl: 'assets/images/mbdtf.jpg', name: 'Анна Ивановна', email: 'anna@company.com', phone: 791902893),
              ProductCard(imageUrl: 'assets/images/mbdtf.jpg', name: 'Анна Ивановна', email: 'anna@company.com', phone: 791902893),
            ],
          )
        ],
      ),
    );
  }
}
