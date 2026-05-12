import 'package:flutter/material.dart';
import 'package:flutter_apps/HarryPotter.dart';
class cookPage extends StatefulWidget {
  String ?name;
  cookPage({super.key,this.name});

  @override
  State<cookPage> createState() => _cookPageState();
}

class _cookPageState extends State<cookPage> {
  var catogorylistImage=[
    'https://m.media-amazon.com/images/I/61HCtQlBneL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/711H+y+H4hL._SY385_.jpg',
    'https://m.media-amazon.com/images/I/8118sbor4XL._AC_UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/91p4hFiMn1L.jpg',
    'https://m.media-amazon.com/images/I/811y8V+qiIL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/91zAcEBuDLL._UF894,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/81lbUVE6e0L._UF1000,1000_QL80_.jpg'
  ];

  var categorynameList=[
    'Indian Cookery',
    'How To Cook Everything Fast',
    'The One Pot Student Cookbook',
    'Vegan Cookbook',
    'Desserts by the Yard',
    'Italian Cookbook',
    'Baking Cookbook'
  ];

  var categorypriceList=[
    1000.00,
    2000.00,
    262.00,
    1400.00,
    650.00,
    900.00,
    450.00
  ];

  var categorydescList=[
    'Indian Cookery – Madhur Jaffrey',
    'How to Cook Everything Fast – Mark Bittman',
    'The One Pot Student Cookbook – Spruce',
    'The Vegan Instant Pot Cookbook – Nisha Vora  ',
    'Desserts by the Yard – Sherry Yard',
    'The Classic Italian Cookbook – Marcella Hazan',
    'Baking Cookbook - Stephanie Sharp'
  ];

  var categoryratingList=[
    '5',
    '4',
    '3',
    '4',
    '5',
    '4',
    '3'
  ];

  var des = [
    'A classic introduction to Indian cuisine by renowned chef Madhur Jaffrey, offering flavorful, authentic recipes and insights into spices and cooking techniques.',
    'A time-saving cookbook filled with simple, fast, and delicious recipes, designed for busy people who want to cook from scratch without spending hours in the kitchen.',
    'A practical and budget-friendly cookbook for students, featuring easy, one-pot meals with minimal prep and cleanup—perfect for beginners and shared kitchens.',
    'A modern guide to plant-based cooking using the Instant Pot, with wholesome, flavorful vegan recipes that are convenient, healthy, and satisfying.',
    'A rich dessert cookbook by pastry chef Sherry Yard, featuring professional-quality yet accessible recipes for cakes, cookies, puddings, and more.',
    'A definitive guide to traditional Italian cooking, showcasing authentic recipes, ingredients, and techniques from one of Italy’s most respected culinary voices.',
    'A versatile baking book offering a wide range of recipes—from breads to cakes and cookies—suitable for both beginners and experienced home bakers.'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
            onTap: ()=>Navigator.pop(context),
            child: Icon(Icons.arrow_back,color: Colors.white)),
        title: Text(widget.name.toString(),style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 25),),
        flexibleSpace: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [Colors.blue, Colors.indigo],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight
              )
          ),
        ),
        centerTitle: true,
      ),
      body: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          mainAxisSpacing: 10,
          crossAxisSpacing:10,
          mainAxisExtent: 500/2,

          crossAxisCount: 2),
          itemCount: categorynameList.length,
          itemBuilder: (context,index){
            int rating = int.parse(categoryratingList[index]);
            return Card(
              elevation: 10,
              color: Color(0xFFE1F5FE),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>HarrypotterPage(des: des[index], name: categorynameList[index],price: categorypriceList[index], image: catogorylistImage[index], desc: categorydescList[index], rating: categoryratingList[index])));
                    },
                    child: Container(
                      height: 180,
                      child: Image.network(catogorylistImage[index]),
                    ),
                  ),
                  Text(categorynameList[index],style: TextStyle(color: Colors.blue[800], fontWeight: FontWeight.bold,fontSize: 16),),
                  Text('₹${categorypriceList[index]}',style: TextStyle(color: Colors.pinkAccent, fontWeight: FontWeight.bold))
                ],
              ),
            );
          }),
    );
  }
}
