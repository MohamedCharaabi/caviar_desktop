import 'package:equatable/equatable.dart';


class Article extends Equatable {

  const Article({
    required this.label,
    required this.imageUrl,
    required this.price,
  });


  final String label;


  final String imageUrl;


  final double price;


  @override

  List<Object?> get props => [label, imageUrl, price];

}

