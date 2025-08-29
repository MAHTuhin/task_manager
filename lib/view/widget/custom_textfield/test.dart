import 'package:flutter/material.dart';

class Test extends StatelessWidget {

  var MyItem=[
    {'img':'https://images.pexels.com/photos/32985210/pexels-photo-32985210.jpeg','title':'Hasan'},
    {'img':'https://images.pexels.com/photos/32985210/pexels-photo-32985210.jpeg','title':'Munna'},
    {'img':'https://images.pexels.com/photos/32985210/pexels-photo-32985210.jpeg','title':'Rakib'},
    {'img':'https://images.pexels.com/photos/32985210/pexels-photo-32985210.jpeg','title':'Sakib'},
    {'img':'https://images.pexels.com/photos/32985210/pexels-photo-32985210.jpeg','title':'Rony'},
    {'img':'https://images.pexels.com/photos/32985210/pexels-photo-32985210.jpeg','title':'Tuhin'},
  ];
  mySnackBar(context,msg){
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
        childAspectRatio: 1.3,crossAxisSpacing: 1
        ),
        itemCount: MyItem.length,
        itemBuilder: (context,index){
          return GestureDetector(
            onTap: (){mySnackBar(context, MyItem[index]['title']);},
            child: Container(
              margin: EdgeInsets.all(10),
              width: double.infinity,
              height: 200,
              child: Image.network(MyItem[index]['img']!,fit: BoxFit.fill,),
            ),
          );
        }
      ),
    );
  }
}
