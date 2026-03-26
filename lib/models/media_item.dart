class MediaItem {
  final int? id;
  final String url;
  final String type; 
  final double lat;
  final double lng;

  MediaItem({this.id, required this.url, required this.type, required this.lat, required this.lng});

  Map<String, dynamic> toMap() {
    return {'url': url, 'type': type, 'lat': lat, 'lng': lng};
  }

  factory MediaItem.fromMap(Map<String, dynamic> map) {
    return MediaItem(
      id: map['id'],
      url: map['url'],
      type: map['type'],
      lat: map['lat'],
      lng: map['lng'],
    );
  }
}