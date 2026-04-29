import '../screens/filter_screen.dart';
import 'package:flutter/material.dart';
class MainDrawer extends StatelessWidget {
  Widget buildListTile(String title,IconData iconData,Function handler)
  {
    return
    ListTile(
            leading: Icon(iconData,size:18),
            title: Text(title,style: TextStyle(
              fontFamily: 'RobotoCondensed',
              fontSize:16,
              fontWeight: FontWeight.bold
            ),),
            onTap:handler,
            
          );
  }
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: <Widget>[
          Container(
            height: 120,
            width: double.infinity,
            padding: EdgeInsets.all(10),
            alignment: Alignment.centerLeft,
            color: Theme.of(context).accentColor,
            child: Text('Cooking Up',style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 18,
              color:Theme.of(context).primaryColor
            ),),
          ),
          SizedBox(height:20),
          buildListTile('Meals', Icons.restaurant,(){
              Navigator.of(context).pushReplacementNamed('/');
          }),
         buildListTile('Filter', Icons.settings,(){
            Navigator.of(context).pushReplacementNamed(FilterScreen.routeName);
         })
            
    
        ],
      ),
    );
  }
}