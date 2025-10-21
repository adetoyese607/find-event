// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class FindEvent extends StatelessWidget {
  const FindEvent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(246, 248, 253, 1) ,
      appBar: AppBar(
        elevation: 0,
       backgroundColor:Colors.transparent,
        leading: Icon(Icons.menu, color: Colors.black,),
        actions: [
         Padding(padding: EdgeInsets.all(10),
         child: Container(
          height: 350,
          width: 35,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(image: AssetImage('assets/images/background12.jpg'), fit: BoxFit.fill)     
        ),
        child: Transform.translate(
        offset: Offset(15, -15),
          child: Container(
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(width: 3, color: Colors.white),
              shape: BoxShape.circle,
              color: Colors.yellow[800],
            ),
          ),
        ),

         ),
         )
        ],
      ),
      body: SafeArea(child: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Colors.white
              ),
              child: TextFormField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search Event',
                  hintStyle: TextStyle(color: Colors.grey),

                ),
              ),
            ),
            SizedBox(height: 38,),

            NewWidget( text: '17', image: 'assets/images/background12.jpg',),
            SizedBox(height: 20,),
            
            NewWidget( text: '18', image: 'assets/images/background12.jpg',),
            SizedBox(height: 20,),
            
            NewWidget( text: '19', image: 'assets/images/background12.jpg',),
            SizedBox(height: 20,),
            
            NewWidget( text: '20', image: 'assets/images/background12.jpg',),
            SizedBox(height: 20,),
          ],
        ),
      )),
    );
  }
}

class NewWidget extends StatelessWidget {
  const NewWidget({
    super.key, this.text, required this.image
  });
  final String? text;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 1,
          child: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(text.toString(), style: TextStyle(color: Colors.blue, fontSize: 25, fontWeight: FontWeight.bold),),
                  Text('SEP', style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),)
              ],
            ),
           
        
          ),
        ),
           Expanded(
            flex: 5,
             child: Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover)
              ),
              child: Container(
                padding: EdgeInsets.all(20),

              decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [
                 Colors.black.withOpacity(.4),
                 Colors.black.withOpacity(.3),
                ]),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text('Bumbershoot 2019', style: TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.bold),),
                SizedBox(height: 10,),
                Row(
                  children: [
                    Icon(Icons.access_time, color: Colors.white,),
                    SizedBox(width: 10,),
                    Text('19:00 PM', style: TextStyle(color: Colors.white, ),)
                  ],
                )
                ],
              ),
              ),
              ),
           )
      ],
    );
  }
}