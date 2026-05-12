import 'package:flutter/material.dart';
import 'package:flutter_apps/HarryPotter.dart';
class nonfictionPage extends StatefulWidget {
  String ?name;
  nonfictionPage({super.key,this.name});

  @override
  State<nonfictionPage> createState() => _nonfictonPageState();
}

class _nonfictonPageState extends State<nonfictionPage> {

  var catogorylistImage=[
    'https://m.media-amazon.com/images/I/71din4TLubL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/81bLPNVfJTL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/61nrtytr4fL._SY522_.jpg',
    'https://m.media-amazon.com/images/I/81DBK93b6jL.jpg',
    'https://m.media-amazon.com/images/I/71f6DceqZAL.jpg',
    'https://m.media-amazon.com/images/I/81F90H7hnML.jpg',
    'https://m.media-amazon.com/images/I/61Ij8nLooNL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/81K-sjd+XhL._UF1000,1000_QL80_.jpg'
  ];

  var categorynameList=[
    'Deep Work',
    'The Diary of a Young Girl',
    'India After Gandhi',
    'A Brief History of Time',
    'Thinking, Fast and Slow',
    'Atomic Habits',
    'The Power of Now',
    'Wings of Fire'
  ];

  var categorypriceList=[
    230.00,
    130.00,
    500.00,
    330.00,
    500.00,
    450.00,
    331.00,
    339.00
  ];

  var categorydescList=[
    'Deep Work – Cal Newport',
    'The Diary of a Young Girl – Anne Frank',
    'India After Gandhi – Ramachandra Guha',
    'A Brief History of Time – Stephen Hawking',
    'Thinking, Fast and Slow – Daniel Kahneman',
    'Atomic Habits – James Clear',
    'The Power of Now – Eckhart Tolle',
    'Wings of Fire – A.P.J. Abdul Kalam'
  ];

  var categoryratingList=[
    '4',
    '3',
    '5',
    '4',
    '5',
    '4',
    '3',
    '4'
  ];

  var des = [
    'A guide to mastering focused work in a distracted world, this book teaches how to achieve peak productivity and success by cultivating deep, undistracted concentration.',
    'A poignant and powerful diary written by Anne Frank, a Jewish teenager hiding during the Holocaust, offering a deeply human perspective on war, fear, and hope.',
    'A comprehensive history of India after independence, exploring its political, social, and economic evolution, and the challenges of building a democratic nation.',
    "A groundbreaking book that explains complex concepts in cosmology—like black holes, time, and the universe's origins—in accessible language for general readers.",
    'A deep dive into the human mind, this book explains how our thinking is divided into fast, intuitive responses and slow, deliberate reasoning, revealing how we make decisions.',
    'A practical and motivational book on how small, consistent changes can lead to remarkable results, with strategies to build good habits and break bad ones.',
    'A spiritual guide that encourages living fully in the present moment as the key to peace, happiness, and enlightenment, free from past regrets and future anxieties.',
    'The inspiring autobiography of Dr. A.P.J. Abdul Kalam, tracing his journey from a humble background to becoming India’s Missile Man and President, filled with life lessons and hope.'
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
                  Text(categorynameList[index],style: TextStyle(color: Colors.blue[800],fontWeight: FontWeight.bold,fontSize: 16),),
                  Text('₹${categorypriceList[index]}',style: TextStyle(color: Colors.pinkAccent, fontWeight: FontWeight.bold))
                ],
              ),
            );
          }),
    );
  }
}
