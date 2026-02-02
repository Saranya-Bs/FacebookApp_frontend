class Post{
  final int id;
  final String caption;
  final List<String> imageUrls;


  final String createdAt;

  Post( {
    required this.id,
    required this.caption,
    required this.imageUrls,
    required this.createdAt,
});

  factory Post.fromJson(Map<String,dynamic> json){
    return Post(
      id: json['id'],
      caption: json['post']?? '',
      createdAt: json['createdAt'],
      imageUrls: json['imageUrls']!=null
        ? List<String>.from(json['imageUrls'])
          : [
        "https://picsum.photos/500/500?random=${json['id']}",
        "https://picsum.photos/501/501?random=${json['id']}",
      ],
    );
  }
}