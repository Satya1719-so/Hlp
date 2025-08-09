import 'package:flutter/material.dart';
import 'package:hlp/petprovider.dart';

class Homepge extends StatefulWidget {
  const Homepge({super.key});

  @override
  State<Homepge> createState() => _HomepgeState();
}

//List<String> buttons = ['Grooming', 'Health'];
final Map<String, List<Map<String, String>>> buttons = {
  'Grooming': [
    {
      'servicep': 'Pet Salon',
      'centername': 'petcenter',
      'city': 'Hyderabad',
      'phone': '12345',
      'rating': '4.9',
      'pettype': 'Dog',
      "image": 'assets/images/Screenshot 2025-08-07 153517.png',
    },
    {
      'servicep': 'Dog Spa',
      'centername': 'petscenter',
      'city': 'Hyderabad',
      'phone': '67890',
      'rating': '4.5',
      'pettype': 'cat',
      "image": 'assets/images/cat_image.jpg',
    },
  ],
  'Health': [
    {
      'servicep': 'Vet Clinic',
      'centername': 'hecenter',
      'city': 'Hyderabad',
      'phone': '54321',
      'rating': '4.5',
      'pettype': 'bird',
      "image": 'assets/images/bird - Copy.jpg',
    },
    {
      'servicep': 'Animal Care',
      'centername': 'helcenter',
      'city': 'Hyderabad',
      'phone': '09876',
      'rating': '4.0',
      'pettype': 'All',
    },
  ],
  'Groomings': [
    {
      'servicep': 'Pet Salon',
      'centername': 'petcenter',
      'city': 'Hyderabad',
      'phone': '12345',
      'rating': '4.9',
      'pettype': 'Dog',
      "image": 'assets/images/Screenshot 2025-08-07 153517.png',
    },
    {
      'servicep': 'Dog Spa',
      'centername': 'petscenter',
      'city': 'Hyderabad',
      'phone': '67890',
      'rating': '4.5',
      'pettype': 'cat',
      "image": 'assets/images/cat_image.jpg',
    },
  ],
  'Healths': [
    {
      'servicep': 'Vet Clinic',
      'centername': 'hecenter',
      'city': 'Hyderabad',
      'phone': '54321',
      'rating': '4.5',
      'pettype': 'bird',
      "image": 'assets/images/bird - Copy.jpg',
    },
    {
      'servicep': 'Animal Care',
      'centername': 'helcenter',
      'city': 'Hyderabad',
      'phone': '09876',
      'rating': '4.0',
      'pettype': 'All',
    },
  ],
};

class _HomepgeState extends State<Homepge> {
  @override
  Widget build(BuildContext context) {
    Size widths = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(title: Text('home')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  //  borderSide: BorderSide.none,
                ),
                hintText: 'Search',
                hintStyle: TextStyle(color: Colors.grey, fontSize: 18),
                prefixIcon: Container(
                  padding: EdgeInsets.all(15),
                  child: Icon(Icons.search, color: Colors.grey),
                  width: 18,
                ),
                // onChanged: (value) {
                //   setState(() {});
                // },
              ),
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height * .03),
          SizedBox(
            height: MediaQuery.of(context).size.height * .05,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: buttons.length, // Number of buttons
              itemBuilder: (context, index) {
                var buttonsname = buttons.keys.toList();
                var selectcatagory = buttonsname[index]; //groooming button
                var serviceList =
                    buttons[selectcatagory]!; //all value of grooming
                List<String> images =
                    serviceList
                        .map(
                          (a) => a['image'] ?? 'assets/images/bird - Copy.jpg',
                        )
                        .toList();
                List<String> servicepsList =
                    serviceList.map((a) => a['servicep']!).toList();
                List<String> namesList =
                    serviceList.map((a) => a['centername']!).toList();
                List<String> rating =
                    serviceList.map((a) => a['rating'] ?? "").toList();
                List<String> pettype =
                    serviceList.map((a) => a['pettype']!).toList();
                print(servicepsList);
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: widths.width * .02),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => Service(
                                allservices: servicepsList,
                                allnames: namesList,
                                allnames1: rating,
                                allnames2: pettype,
                                allimages: images,
                              ),
                        ),
                      );
                      print(servicepsList);
                    },
                    style: ElevatedButton.styleFrom(
                      side: BorderSide(color: Colors.grey, width: 1.5),
                      elevation: 1,
                    ),
                    child: Text(selectcatagory),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height * .03),
          Container(
            //  color: Colors.blueGrey[100],
            width: widths.width * 0.95,
            height: widths.height * 0.23,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: buttons.values.expand((a) => a).length,
              itemBuilder: (context, index) {
                var allitems = buttons.values.expand((a) => a).toList();
                var names = allitems[index];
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
                        image: AssetImage(
                          names['image'] ?? "assets/images/bird - Copy.jpg",
                        ),
                        fit: BoxFit.cover,
                        height: 80,
                        width: 80,
                      ),
                      // Image.asset(
                      //   'assets/images/petcenter3.jpg',
                      //   fit: BoxFit.cover,
                      // ),
                      // leading: Icon(Icons.category), // Example icon
                      subtitle: Column(
                        children: [
                          Text('${names['centername']}'),
                          Text('${names['city']}'),
                          Text('${names['rating']}'),
                          ElevatedButton(onPressed: () {}, child: Text('book')),
                        ],
                      ),
                      // trailing: ElevatedButton(
                      //   onPressed: () {},
                      //   child: Text('Book'),
                      // ),
                      onTap: () {
                        // Handle list item tap
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
