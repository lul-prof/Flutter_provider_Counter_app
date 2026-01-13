import 'package:flutter/material.dart';
import 'package:flutter_provider_counter_app/providers/counter_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
         title: Text(
          'Counter App',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w800,
            letterSpacing: 5.0
          ),
          ),
         leading: Icon(Icons.countertops),
      ),
      body: Card(
        color: Colors.grey[200],
        elevation: 4,
        shadowColor: Colors.green,
        margin: EdgeInsets.all(8.0),
        child: SizedBox.expand(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Card(
                color: Colors.grey[300],
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    context.watch<CounterProvider>().counterValue.toString(),
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w800,
                      fontSize: 30.0
                    ),
                    ),
                ),
              ),
              SizedBox(height: 26.0,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FilledButton(
                    style:FilledButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white
                    ) ,
                    onPressed: () {
                      context.read<CounterProvider>().decrement();
                      
                  }, child: Text('Decrement'),
                  ),
        
                  SizedBox(width: 10.0,),
        
                  FilledButton(
                    style:FilledButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white
                    ) ,
                    onPressed: () {
                      context.read<CounterProvider>().increment();
                    
                  }, child: Text('Increment'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}