import 'package:flutter/material.dart';
import 'package:learn_provider/model.dart';
import 'package:provider/provider.dart';

class TestProviderOfContextChild extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // var model = Provider.of<Model>(context, listen: false);
    return Column(
      children: [
        SizedBox(height: 20),

        //Text(context.read<Model>().Valu01),
        Text(context.watch<Model>().Valu01),

        SizedBox(height: 20),
        MaterialButton(
          onPressed: () {
            context.read<Model>().changeValu01();
          },
          color: Colors.blue,
          child: Text(
            "click",
            style: TextStyle(fontSize: 23, color: Colors.white),
          ),
        ),
      ],
    );
  }
}
