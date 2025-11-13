class BucketItem {
  final int? id;
  final String placeName;
  final bool isVisited;

  BucketItem({
    this.id,
    required this.placeName,
    this.isVisited = false, // Default to not visited
  });

  // Convert a BucketItem into a Map.
  // The keys must correspond to the names of the
  // columns in the database.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'placeName': placeName,
      'isVisited': isVisited ? 1 : 0, 
    };
  }

  // Convert a Map into a BucketItem.
  factory BucketItem.fromMap(Map<String, dynamic> map) {
    return BucketItem(
      id: map['id'],
      placeName: map['placeName'],
      isVisited: map['isVisited'] == 1, 
    );
  }
}