
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider1/provider/provider.dart';
import 'package:provider/provider.dart';

class ExmpleOneProviderScr extends StatefulWidget {
  ExmpleOneProviderScr({super.key});

  @override
  State<ExmpleOneProviderScr> createState() => _MultiProviderState();
}

class _MultiProviderState extends State<ExmpleOneProviderScr> {
  //double value = 1;
  @override
  Widget build(BuildContext context) {
    print("the whole widget rebulid");
    //final provider = Provider.of<ExmpleOne>(context);
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Consumer<ExmpleOne>(builder: (context, value, child){
            return Slider(
                min: 0,
                max: 1,
                value: value.value, onChanged: (val) =>
                value.setValue(val)
            );
          }),

          Consumer<ExmpleOne>(builder: (context, value, child){
            print("only one widget rebuliding");
            return Row(
              children: [
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(value.value)
                  ),
                ),

                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                      color: Colors.red.withOpacity(value.value)
                  ),
                )
              ],
            );
          })

        ],
      ),
    );
  }
}

