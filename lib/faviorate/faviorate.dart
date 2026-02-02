import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/provider.dart';

class FaviorateScreem extends StatefulWidget {
  const FaviorateScreem({super.key});

  @override
  State<FaviorateScreem> createState() => _FaviorateScreemState();
}

class _FaviorateScreemState extends State<FaviorateScreem> {
  //List<int> selectedItem = [];
  @override
  Widget build(BuildContext context) {
    print("the whole widget rebulid");
  //final favProvider = Provider.of<FavouriteProvider>(context);
    return Scaffold(
      body: ConstrainedBox(
            constraints: BoxConstraints.expand(),
            child: ListView.builder(itemBuilder: (context, index){
              return Consumer<FavouriteProvider>(builder: (context, value, child) {

                return ListTile(
                onTap: () {
                  if(value.selectedItem.contains(index)){
                    value.removeItem(index);
                  }else {
                    value.addItem(index);
                  }


                },
                title: Text('item ' + index.toString()),
                trailing: Icon(
                    value.selectedItem.contains(index) ? Icons.favorite : Icons.favorite_border_outlined //selectedItem create error
                ),
              );
            });
      }
      ),

    )
    );
  }
}
