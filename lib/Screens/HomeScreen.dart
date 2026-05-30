import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:other/store/counter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  
  final counter = Counter();

  List<String> item = ['car', 'pencil', 'box', 'top', 'pen', 'bag', 'bat'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Center(
            child: Text('Hi Everyone',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 35,
            ),
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          GestureDetector(
            onTap: () {
              counter.increment();
            },
            child: Container(
              width: 100,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.green[300],
                borderRadius: BorderRadius.all(Radius.circular(20),),
              ),
              child: Center(
                child: Text('Click Me',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
                ),
              ),
            ),
          ),
          Observer(builder: (_){
            return SizedBox(
            height: 80,
            width: 80,
            child: Center(child: Text(counter.count.toString())),
          );
          }),
          const SizedBox(
            height: 20,
          ),
          GestureDetector(
            onTap: () {
              //reset();
              counter.reset();
              
            },
            child: Container(
              width: 100,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.blue[300],
                borderRadius: BorderRadius.all(Radius.circular(20),),
              ),
              child: Center(
                child: Text('Reset',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.amber,
              borderRadius: BorderRadius.circular(20),
            ),
            padding: EdgeInsets.all(5),
            
            height: 150,
            width: MediaQuery.of(context).size.width,
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: item.length,
              itemBuilder: (context,index){
              return Container(
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(20),
                ),
                margin: EdgeInsets.all(10),
                padding: EdgeInsets.all(10),
                height: 50,
                width: 120,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 5,
                    ),
                    Icon(Icons.abc,
                    size: 30,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Text('Today'),
                    Text('Find Flight',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                    ),
                  ],
                ),
              );
              
            }
            
            )
          ),
          
        ],
      ),
    );
  }
}