class ItemModel {
  final String title;
  final String description;
  final String imageUrl;
  final double price;
  final List<String> sampleImages;
  final List<double> samplePrices; 

  ItemModel({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.sampleImages,
    required this.samplePrices, 
  });
}
