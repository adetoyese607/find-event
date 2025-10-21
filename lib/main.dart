// ignore_for_file: deprecated_member_use, avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_application_1/find_event.dart';
import 'package:page_transition/page_transition.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
      
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
  
}

class _MyHomePageState extends State<MyHomePage> with SingleTickerProviderStateMixin{

  late AnimationController _scaleController;
 late Animation<double> _scaleAnimation;

  bool hide = false;

  @override
  void initState() {
    super.initState();

    _scaleController = AnimationController(
      vsync: this,
    duration: Duration(milliseconds: 300)
    
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 30.0
    ).animate(_scaleController)..addStatusListener((status){
      if (status == AnimationStatus.completed) {
        Navigator.push(context, PageTransition(child: FindEvent(), type: PageTransitionType.fade));
      }
    });
    
  }

  @override
  void dispose() {
    super.dispose();

    _scaleController.dispose();
  }



  @override
  Widget build(BuildContext context) {

    return Scaffold(
    

      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          // color: Colors.red,
          image: DecorationImage(image: AssetImage('assets/images/background12.jpg'),
          fit: BoxFit.cover,

          
          )
        ),
        child: Container(
          padding: EdgeInsets.all(20,),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              colors: [
              Colors.black.withOpacity(.9),
              Colors.black.withOpacity(.6),
              Colors.black.withOpacity(.8),
              Colors.black.withOpacity(.3),
            ])
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                child: Text('Find the best Location near you for a good night rest', style: TextStyle(
            color: Colors.white,fontSize: 40, height: 1.1, fontWeight: FontWeight.bold
                ),),
              ),
              SizedBox(height: 30,),
               Container(
                child: Text('Let us find you an event for your interest', style: TextStyle(
            color: Colors.white70,fontSize: 25,  fontWeight: FontWeight.w100, 
                ),),
              ),
              SizedBox(height: 150,),
              InkWell(
                onTap: (){
                  _scaleController.forward();
                },
                child: AnimatedBuilder(
                  animation: _scaleController,
                  builder: (context, child) => Transform.scale(
                    scale: _scaleAnimation.value,
                    child:  Container(
                      width: double.infinity,
                      height: 60,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(50)
                    ),
                    child:hide == false ? Row(
                     mainAxisAlignment: MainAxisAlignment.spaceAround,
                     crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text('Find Nearest Event', style: TextStyle(color: Colors.white, fontSize: 17),),
                    
                        Icon(Icons.arrow_forward, color: Colors.white,),
                      ],
                    ) : Container(),
                    ),
                  )
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
