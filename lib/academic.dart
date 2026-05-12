import 'package:flutter/material.dart';
import 'package:flutter_apps/HarryPotter.dart';
class academicPage extends StatefulWidget {
  String ?name;
  academicPage({super.key,this.name});

  @override
  State<academicPage> createState() => _academicPageState();
}

class _academicPageState extends State<academicPage> {

  var catogorylistImage=[
    'https://m.media-amazon.com/images/I/81B3Cv13cYL._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/3155JuZUUPL.jpg',
    'https://m.media-amazon.com/images/I/71CrTyKsazL.jpg',
    'https://rukminim2.flixcart.com/image/850/1000/xif0q/book/v/g/0/-original-imagxz59cy8vveuf.jpeg?q=20&crop=false',
    'https://m.media-amazon.com/images/I/A1J1u-50FML._UF1000,1000_QL80_.jpg',
    'https://m.media-amazon.com/images/I/81CECg9hukL.jpg'
  ];

  var categorynameList=[
    'Database System Concepts',
    'Human Physiology',
    'Indian Polity',
    'General Knowledge 2025',
    'RD Sharma Mathematics',
    'Organic Chemistry'
  ];

  var categorypriceList=[
    1000.00,
    3990.00,
    730.00,
    330.00,
    1000.00,
    900.00
  ];

  var categorydescList=[
    'Database System Concepts – Silberschatz, Korth',
    'Human Physiology – Guyton and Hall',
    'Indian Polity – M. Laxmikanth',
    'General Knowledge 2025 – Arihant Publications',
    'RD Sharma Mathematics – R.D. Sharma',
    'Organic Chemistry – Morrison & Boyd'
  ];

  var categoryratingList=[
    '5',
    '4',
    '3',
    '4',
    '5',
    '4'
  ];

  var des = [
    'A foundational textbook that covers core principles of database systems, including design, architecture, SQL, transactions, and modern data management techniques.',
    'A detailed and authoritative text on the functions of the human body, widely used in medical education for its clarity and depth in explaining complex physiological processes.',
    'A go-to reference for Indian constitutional and political systems, extensively used by civil services aspirants for its structured explanation of governance, rights, and institutions.',
    'A comprehensive book for competitive exam preparation, covering current affairs, history, geography, science, and general awareness updated for the year 2025.',
    'A widely trusted textbook for school students, offering thorough explanations and practice problems in mathematics, aligned with CBSE curriculum standards.',
    'A classic text that provides in-depth knowledge of organic chemistry concepts, mechanisms, and reactions, making it ideal for students preparing for advanced exams and studies.'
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
