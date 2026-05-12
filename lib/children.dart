import 'package:flutter/material.dart';
import 'package:flutter_apps/HarryPotter.dart';
class childrenPage extends StatefulWidget {
  String ?name;
  childrenPage({super.key,this.name});

  @override
  State<childrenPage> createState() => _childrenPageState();
}

class _childrenPageState extends State<childrenPage> {

  var catogorylistImage=[
    'https://m.media-amazon.com/images/I/81jXrd7PYcL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/71-GaomiZLL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/51pW0Ych-8L._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/51UQWP-yDtL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/81YRlhnJvgL.jpg',
    'https://m.media-amazon.com/images/I/81vrUdusP0L._SY522_.jpg',
    'https://m.media-amazon.com/images/I/61X4m2C8YnL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/71yQgS5COGL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/61CqVs+s6QL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/619Cfyxu4rL._AC_UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/81Dp5Of3zeL._UF1000,1000_QL80_.jpg'
  ];

  var categorynameList=[
    'Dear Zoo',
    'Peppa Pig',
    'Amelia Bedelia Series',
    'Birbal the Wise',
    'The Famous Five Series',
    'Diary of a Wimpy Kid',
    'Nancy Drew Series',
    'Geronimo Stilton Series',
    'The Find-Outers',
    'One,Two,Buckle My Shoe',
    'Roald Dahl Series'
  ];

  var categorypriceList=[
    630.00,
    300.00,
    150.00,
    100.00,
    149.00,
    270.00,
    599.00,
    266.00,
    499.00,
    400.00,
    630.00
  ];

  var categorydescList=[
    'Dear Zoo – Rod Campbell',
    "Peppa's First Pet",
    'Amelia Bedelia Series – Peggy Parish',
    'Birbal the Wise – Amar Chitra Katha',
    'Five on a Treasure Island - Enid Blyton',
    'Rodrick Rules – Jeff Kinney',
    'The Secret in the Old Attic - Carolyn Keene',
    'Magical Mission - Elisabetta Dami',
    'The Mystery of the Secret Room - Enid Blyton',
    'One,Two,Buckle My Shoe - Agatha Christie',
    'Charlie and the Chocolate Factory - Roald Dahl'
  ];

  var categoryratingList=[
    '4',
    '3',
    '4',
    '3',
    '5',
    '4',
    '5',
    '4',
    '5',
    '4',
    '3'
  ];

  var des = [
    'A delightful lift-the-flap book where a child writes to the zoo for a pet, and receives a series of unsuitable animals before finding the perfect one.',
    'A charming story where Peppa Pig gets her first pet, a fish named Goldie, and learns how to care for animals in a fun and gentle way.',
    'A humorous series featuring Amelia Bedelia, a literal-minded housekeeper whose misunderstandings lead to hilarious outcomes and creative problem-solving.',
    'A collection of witty and wise tales about Birbal, the clever advisor in Emperor Akbar’s court, known for his intelligence and problem-solving.',
    'The first adventure of the Famous Five—Julian, Dick, Anne, George, and Timmy the dog—as they discover an old map and go on a thrilling island treasure hunt.',
    'The second book in the Diary of a Wimpy Kid series where Greg Heffley deals with sibling rivalry and middle school life, especially with his annoying older brother Rodrick.',
    'Nancy Drew investigates a mysterious song manuscript and a missing scientist, uncovering secrets hidden in an old attic.',
    'In this Geronimo Stilton adventure, Geronimo travels through time to complete a magical mission and learn valuable lessons from the past.',
    'A thrilling story where Fatty and the Five Find-Outers stumble upon a hidden room and uncover a dangerous criminal plot.',
    'A Hercule Poirot mystery where a simple nursery rhyme becomes a clue in solving the suspicious murder of a dentist.',
    'A fantastical tale where poor Charlie Bucket wins a golden ticket to visit Willy Wonka’s magical chocolate factory, leading to amazing surprises and moral lessons.'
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
