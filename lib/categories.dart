import 'package:flutter/material.dart';
import 'package:flutter_apps/academic.dart';
import 'package:flutter_apps/children.dart';
import 'package:flutter_apps/cook.dart';
import 'package:flutter_apps/fiction.dart';
import 'package:flutter_apps/nonfiction.dart';
import 'package:flutter_apps/poetry.dart';
import 'package:flutter_apps/religious.dart';

import 'cart.dart';
import 'home.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  var categoriesname=['Fiction','Non-Fiction','Academic',"Children's Books",'Religious & Astrology','Literature & Poetry','Cookbooks'];
  var categoriesitems=[
    'Mystery, Thriller, Science, Historical',
    'Biographies, Philosophy, Politics',
    'School books, Engineering, Medical',
    'Kids, Adventure, Mystery',
    'Bhagavad Gita, Bible, Quran, Astrology',
    'Classic Novels, Indian Literature',
    'Indian Recipes, Baking, Desserts'];

  var image=[
    'https://t3.ftcdn.net/jpg/11/84/04/32/360_F_1184043219_T5dVw4rdMEtYzON7u2SVlvoOiOpkMohx.jpg',
    'https://thumbs.dreamstime.com/b/educated-philosophy-knowledge-book-day-world-wisdom-educated-118481270.jpg',
    'https://www.shutterstock.com/image-photo/light-bulbs-books-concept-reading-600nw-2046062258.jpg',
    'https://fiverr-res.cloudinary.com/f_auto,q_auto/v1/attachments/generic_asset/asset/7b0bb2de39612f198f7bc8540d026a60-1686007522788/kids-book-example.png',
    'https://miro.medium.com/v2/resize:fit:1024/1*IkfzSJbxGhHsim8ZbDWFXg.jpeg',
    'https://thumbs.dreamstime.com/b/open-book-maple-leaves-25308175.jpg',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTSGZk9JkW_rxo_0GG_lfqBx9hP9SwNN9w-7Q&s'

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: InkWell(
              onTap: ()=>Navigator.pop(context),
              child: Icon(Icons.arrow_back,color: Colors.white)),
          title: Text('Categories',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 25),),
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
            actions: [
              Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(onTap:(){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>cartPage()));
                  },
                      child: Icon(Icons.shopping_cart_rounded,color: Colors.white,)
                  )
              ),
                Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(onTap:(){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));
                },
                    child: Icon(Icons.logout_outlined,color: Colors.white,)
                )
                ),
            ],
        ),
        body: Container(
          //color: Color(0xFFE1F5FE),
          child: ListView.builder(
              itemCount: categoriesname.length,
              itemBuilder: (context,index){
                return  Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Container(
                      height: 130,

                      child: Card(
                        color: Color(0xFFE1F5FE),
                        elevation: 5,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                              Container(
                                  height: 80,
                                  width: 100,
                                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
                                  child: ClipRRect(borderRadius: BorderRadius.circular(10),
                                  child: Image.network(image[index],fit: BoxFit.cover,)),
                              ),
                            const SizedBox(width: 10),
                               Expanded(
                                 child: Column(
                                   crossAxisAlignment: CrossAxisAlignment.start,
                                   mainAxisSize: MainAxisSize.min,
                                   children: [
                                     Text(categoriesname[index],style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20,color: Colors.blue[800]),),
                                     Text(categoriesitems[index],style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16,color: Colors.black87)),
                                   ],
                                 ),
                               ),
                            InkWell(
                                onTap: (){
                                  if(index==0)
                                    {
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=>fictionPage(name: categoriesname[index])));
                                    }
                                  if(index==1)
                                  {
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>nonfictionPage(name: categoriesname[index])));
                                  }
                                  if(index==2)
                                  {
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>academicPage(name: categoriesname[index])));
                                  }
                                  if(index==3)
                                  {
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>childrenPage(name: categoriesname[index])));
                                  }
                                  if(index==4)
                                  {
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>religiousPage(name: categoriesname[index])));
                                  }
                                  if(index==5)
                                  {
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>poetryPage(name: categoriesname[index])));
                                  }
                                  if(index==6)
                                  {
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>cookPage(name: categoriesname[index])));
                                  }
                                },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Icon(Icons.arrow_forward_ios, color: Colors.blue[900]),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                );
              }),
        )
    );
  }
}
