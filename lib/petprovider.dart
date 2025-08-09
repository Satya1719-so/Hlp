import 'package:flutter/material.dart';
import 'package:hlp/detail.dart';
import 'package:hlp/homepge.dart';

class Service extends StatelessWidget {
  Service({
    super.key,
    required this.allservices,
    required this.allnames,
    required this.allnames1,
    required this.allnames2,
    required this.allimages,
  });
  List<String> allservices;
  List<String> allnames;
  List<String> allnames1;
  List<String> allnames2;
  List<String> allimages;
  @override
  Widget build(BuildContext context) {
    Size widths = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(title: Text('Service Page')),
      body: Container(
        //  color: Colors.blueGrey[100],
        width: widths.width * 0.95,
        height: widths.height * 0.23,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: allservices.length,
          itemBuilder: (context, index) {
            var servicep = allservices[index];
            var rating = allnames1[index];
            var pettype = allnames2[index];
            var name = allnames[index];
            //  print(name);
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: widths.width * .02),
              child: Container(
                width: widths.width * .4,
                decoration: BoxDecoration(
                  color: Colors.blueGrey[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListTile(
                  title: Image(
                    image: AssetImage(allimages[index]),
                    fit: BoxFit.cover,
                    height: 80,
                    width: 80,
                  ),
                  // leading: Icon(Icons.category), // Example icon
                  subtitle: Column(
                    children: [
                      Text("Types: $servicep"),
                      Text("Name: $name"),
                      Text("Rating: $rating"),
                      Text("PetType:  $pettype"),
                      Icon(Icons.badge_outlined),
                      //ElevatedButton(onPressed: () {}, child: Text('book')),
                    ],
                  ),
                  // trailing: ElevatedButton(
                  //   onPressed: () {},
                  //   child: Text('Book'),
                  // ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Detail()),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
