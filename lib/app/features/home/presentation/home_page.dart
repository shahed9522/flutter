import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  var counter = 0;

  HomePage({
    super.key,
  });

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(
    BuildContext context,
  ) {
    debugPrint(
      '_HomePageState',
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Home',
        ),
      ),
      body: Center(
        child: Text(
          'Counter: ${widget.counter}',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(
          Icons.add,
        ),
        onPressed: () {
          setState(
            () {
              widget.counter++;
            },
          );
        },
      ),
      bottomNavigationBar: null,
    );
  }
}
