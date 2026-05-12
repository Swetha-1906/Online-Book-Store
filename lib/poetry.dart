import 'package:flutter/material.dart';
import 'package:flutter_apps/HarryPotter.dart';
class poetryPage extends StatefulWidget {
  String ?name;
  poetryPage({super.key,this.name});

  @override
  State<poetryPage> createState() => _poetryPageState();
}

class _poetryPageState extends State<poetryPage> {
  var catogorylistImage=[
    'https://m.media-amazon.com/images/I/51QRgmfetKL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/81J6APjwxlL.jpg',
    'https://m.media-amazon.com/images/I/81QrFAsO4tL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/91CExBt2f0L._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/71l9WWa-rXL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/71ZUAQQ-9IL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/71MQXRzcqCL._UF1000,1000_QL80_.jpg'
  ];

  var categorynameList=[
    'Jane Eyre',
    'The Midnight Library',
    'Gitanjali',
    'The Palace of Illusions',
    'Milk and Honey',
    'Leaves of Grass',
    'Where the Sidewalk Ends'
  ];

  var categorypriceList=[
    237.00,
    385.00,
    1599.00,
    699.00,
    450.00,
    1499.00,
    900.00
  ];

  var categorydescList=[
    'Jane Eyre – Charlotte Brontë',
    'The Midnight Library – Matt Haig',
    'Gitanjali – Rabindranath Tagore',
    'The Palace of Illusions - C.B.Divakaruni',
    'Milk and Honey – Rupi Kaur',
    'Leaves of Grass – Walt Whitman',
    'Where the Sidewalk Ends – Shel Silverstein'
  ];

  var categoryratingList=[
    '5',
    '4',
    '4',
    '5',
    '3',
    '4',
    '4'
  ];

  var des = [
    'A Gothic romance following the life of the resilient and independent Jane Eyre, as she navigates love, morality, and self-worth in Victorian England.',
    'A thought-provoking novel where a woman finds herself in a magical library between life and death, exploring infinite versions of her life and the choices that shaped them.',
    'A Nobel Prize-winning collection of spiritual poems expressing devotion, love, and a deep connection with the divine, blending Eastern mysticism with lyrical beauty.',
    'A feminist retelling of the Mahabharata from Draupadi’s point of view, reimagining the epic through the eyes of its most complex female character.',
    'A collection of raw and emotional poetry and prose about love, trauma, healing, and womanhood, known for its minimalistic style and powerful themes.',
    'A groundbreaking collection of free verse poetry celebrating nature, the human spirit, democracy, and the interconnectedness of all life.',
    'A whimsical and imaginative collection of poems and drawings for children and adults alike, filled with humor, wordplay, and thought-provoking themes.'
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
