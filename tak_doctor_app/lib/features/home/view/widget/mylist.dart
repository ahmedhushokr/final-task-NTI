class Mylist {
  final String image;
  final String name;
  final String review;
  final String views;
  final String disc;

  Mylist({
    required this.image,
    required this.name,
    required this.review,
    required this.views,
    required this.disc,
  });
}

List<Mylist> list = [
  Mylist(
    image: 'assets/images/image.png',
    name: 'Dr. Pediatrician',
    disc: 'Specialist Cardiologist ',
    review: '2.4',
    views: '(2480 views)',
  ),
  Mylist(
    image: 'assets/images/image2.png',
    name: 'Dr. Mistry Brick ',
    disc: 'Specialist Cardiologist ',
    review: '2.8',
    views: '(2480 views)',
  ),
  Mylist(
    image: 'assets/images/image3.png',
    name: 'Dr. Ether Wall',
    disc: 'Specialist Cancer  ',
    review: '2.7',
    views: '(2480 views)',
  ),
  Mylist(
    image: 'assets/images/image4.png',
    name: 'Dr. Johan smith',
    disc: 'Specialist Cardiologist ',
    review: '2.4',
    views: '(2480 views)',
  ),
];
