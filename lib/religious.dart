import 'package:flutter/material.dart';
import 'package:flutter_apps/HarryPotter.dart';
class religiousPage extends StatefulWidget {
  String ?name;
  religiousPage({super.key,this.name});

  @override
  State<religiousPage> createState() => _religiousPageState();
}

class _religiousPageState extends State<religiousPage> {
  var catogorylistImage=[
    'https://m.media-amazon.com/images/I/81HR0LQ5ZmL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/61QK+pEfC7L._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/519xaY0E5OL._SY466_.jpg',
    'https://m.media-amazon.com/images/I/7108PfgVGDL.jpg',
    'https://m.media-amazon.com/images/I/61hGte+Zj2L._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/81RcLmyFYOL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/71k80GR0AYL._SY522_.jpg',
    'https://m.media-amazon.com/images/I/913Ijvg0isL._UF1000,1000_QL80_.jpg'
  ];

  var categorynameList=[
    'Bhagavad Gita',
    'Krsna',
    'Sita',
    'Jaya',
    'Mere Christianity',
    'Reclaim Your Heart',
    'Astrology for Beginners',
    'Astrology Made Easy'
  ];

  var categorypriceList=[
    325.00,
    355.00,
    449.00,
    599.00,
    900.00,
    265.00,
    135.00,
    362.00
  ];

  var categorydescList=[
    'Bhagavad Gita As It Is',
    'Krsna - The Supreme Personality of Godhead',
    'Sita - Devdutt Pattanaik',
    'Jaya - Devdutt Pattanaik',
    'Mere Christianity – C.S. Lewis',
    'Reclaim Your Heart – Yasmin Mogahed',
    'Astrology for Beginners – B.V. Raman',
    'Astrology Made Easy – Yasmin Boland'
  ];

  var categoryratingList=[
    '5',
    '5',
    '4',
    '5',
    '3',
    '3',
    '4',
    '3'
  ];

  var des = [
    "A faithful translation and commentary on the Bhagavad Gita, presenting the spiritual wisdom of Lord Krishna's teachings in the Vaishnava tradition.",
    "A narrative retelling of Lord Krishna’s life and pastimes from the Srimad Bhagavatam, highlighting His divinity and eternal message.",
    "A reinterpretation of the Ramayana from Sita’s perspective, exploring her strength, choices, and role in the epic with a mix of myth, folklore, and feminism.",
    "A richly illustrated retelling of the Mahabharata, blending the main storyline with lesser-known regional versions, folk tales, and symbolic insights.",
    "A classic Christian apologetic work that explains the core beliefs of Christianity through logical reasoning, originally delivered as radio talks during World War II.",
    "A spiritual and emotional guide for personal transformation, encouraging detachment from worldly pain and rediscovering peace through faith in God.",
    "A foundational text that introduces the principles of Vedic astrology, covering charts, planetary influences, and predictive techniques in a structured way.",
    "A modern and accessible guide to understanding your birth chart and the basics of astrology, aimed at helping readers use astrological insight in everyday life."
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
