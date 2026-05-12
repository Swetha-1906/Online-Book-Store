import 'package:flutter/material.dart';
import 'package:flutter_apps/HarryPotter.dart';
class fictionPage extends StatefulWidget {
  String ?name;
  fictionPage({super.key,this.name});

  @override
  State<fictionPage> createState() => FictionState();
}

class FictionState extends State<fictionPage> {
  var catogorylistImage=[
    'https://almabooks.com/wp-content/uploads/2016/10/9781847493699.jpg',
    'https://m.media-amazon.com/images/I/81NQA1BDlnL._UF1000,1000_QL80_.jpg',
    'https://store.gollancz.co.uk/cdn/shop/products/9781399622912-original.jpg?v=1751002148',
    'https://miro.medium.com/v2/resize:fit:1400/1*4lFnRz3zX4vyk31h2iVeHw@2x.jpeg',
    'https://upload.wikimedia.org/wikipedia/en/thumb/f/fe/CharlotteWeb.png/250px-CharlotteWeb.png',
    'https://m.media-amazon.com/images/I/81nV6x2ey4L._UF894,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/71Jzezm8CBL._SY522_.jpg',
    'https://m.media-amazon.com/images/I/81OkWjcf4WL._UF1000,1000_QL80_.jpg',
  ];

  var categorynameList=[
    'Pride and Prejudice',
    'Harry Potter Series',
    'Dune',
    'The Fault in our Stars',
    "Charlotte's Web",
    'Lord of Rings',
    'A Game of Thrones',
    'The Nightingale',

  ];

  var categorypriceList=[
    450.00,
    499.00,
    300.00,
    450.00,
    500.00,
    2500.00,
    2200.00,
    1443.00,
  ];

  var categorydescList=[
    'Pride and Prejudice - Jane Austen',
    'HP and the Prisoner of Azkaban - J.K.Rowling',
    'Dune - Frank Herbert',
    'The Fault in our Stars - John Green',
    "Charlotte's Web - E.B.White",
    'Lord of Rings - J.R.R.Tolkien',
    'A Game of Thrones – George R.R. Martin',
    'The Nightingale – Kristin Hannah',
  ];

  var categoryratingList=[
    '4',
    '5',
    '3',
    '3',
    '4',
    '3',
    '4',
    '3',
  ];

  var des = [
    'A witty romantic novel about Elizabeth Bennet and her evolving relationship with the proud Mr. Darcy, exploring themes of love, class, and societal expectations in 19th-century England.',
    'Harry returns to Hogwarts for his third year and discovers the truth about Sirius Black, an escaped prisoner believed to be after him, as secrets from his past begin to unfold.',
    'Set on the desert planet Arrakis, this epic sci-fi novel follows Paul Atreides as he navigates political intrigue, rebellion, and prophecy in a battle for control over the valuable spice melange.',
    'A heart-wrenching love story between two teenagers, Hazel and Gus, who meet at a cancer support group and confront life, death, and love with honesty and humor.',
    "A touching children's classic about the friendship between a pig named Wilbur and a wise spider, Charlotte, who weaves words into her web to save him from slaughter.",
    'An epic fantasy tale of Frodo Baggins, a humble hobbit who must destroy a powerful ring to save Middle-earth from the dark lord Sauron’s tyranny.',
    'The first in the A Song of Ice and Fire series, this fantasy novel weaves political intrigue, war, and betrayal among noble families vying for the Iron Throne in the land of Westeros.',
    'A powerful World War II novel about two French sisters, Vianne and Isabelle, who resist the Nazi occupation in very different ways, showcasing female resilience and sacrifice.'
  ];

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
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
