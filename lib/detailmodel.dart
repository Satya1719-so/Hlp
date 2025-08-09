import 'dart:core';

class Detailmodel {
  Detailmodel({
    required this.name,
    required this.address,
    required this.phone,
    required this.service,
    required this.docname,
    required this.cardimage,
    required this.drimage,
  });
  final String name;
  final String address;
  final String phone;
  final String service;
  final String docname;
  final String cardimage;
  final String? drimage;
}

final List<Detailmodel> details = [
  Detailmodel(
    name: 'saatyaclinic',
    address: "hyderabad",
    phone: "123647",
    service: 'grooming',
    docname: "dr smith",
    cardimage: "assets/images/petcenter1.jpg",
    drimage: "assets/images/drimage1.jpg",
  ),
  Detailmodel(
    name: 'Racyaclinic',
    address: "hyderabad",
    phone: "123647",
    service: 'grooming',
    docname: "dr jane",
    cardimage: "assets/images/petcenter2.jpg",
    drimage: "assets/images/drimage2.jpg",
  ),
  Detailmodel(
    name: 'atyasclinic',
    address: "hyderabad",
    phone: "123647",
    service: 'grooming',
    docname: "dr john",
    cardimage: "assets/images/petcenter3.jpg",
    drimage: "assets/images/drimage3.jpg",
  ),
  Detailmodel(
    name: 'tyatclinic',
    address: "hyderabad",
    phone: "123647",
    service: 'grooming',
    docname: "dr jane",
    cardimage: "assets/images/petcenter4.jpg",
    drimage: "assets/images/drimage4.jpg",
  ),
];
