import 'package:flutter/material.dart';
import 'package:hlp/detailmodel.dart';

class Detail extends StatefulWidget {
  Detail({
    super.key,
    //required this.Details
  });
  //List<Detailmodel> Details = [];
  @override
  State<Detail> createState() => _DetailState();
}

//List<Detailmodel> Details = [];

class _DetailState extends State<Detail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail Page')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: details.length,
              itemBuilder: (context, index) {
                var centers = details[index];
                return Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        width: double.infinity,
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(color: Colors.grey, blurRadius: 5),
                          ],
                        ),
                        child: Image(
                          image: AssetImage(centers.cardimage),
                          fit: BoxFit.cover,
                        ),
                        // Image.asset(
                        //   'assets/images/Screenshot 2025-05-13 184227.png', // Replace with your image path
                        //  fit: BoxFit.cover,
                        // ),
                      ),
                    ),
                    Positioned(
                      left: 16,
                      bottom: 16,
                      right: 16,
                      child: Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  //'Name: John Doe',
                                  'Name:${centers.name}',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                  ),
                                ),
                                Text(
                                  'Address: ${centers.address}',
                                  style: TextStyle(color: Colors.black),
                                ),
                                Text(
                                  'Phone: ${centers.phone}',
                                  style: TextStyle(color: Colors.black),
                                ),
                                Text("Grooming -${centers.service}"),
                              ],
                            ),
                            Spacer(),
                            Column(
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 20,
                                      backgroundImage: AssetImage(
                                        centers.drimage ??
                                            "assets/images/drimage1.jpg",
                                      ),
                                    ),
                                    SizedBox(width: 2),
                                    Text(
                                      '${centers.docname}- vetenarian',
                                      style: TextStyle(color: Colors.black),
                                    ),
                                  ],
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    // Handle booking action
                                  },
                                  child: Text('Book Now'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          // ...rest of your page...
        ],
      ),
    );
  }
}
