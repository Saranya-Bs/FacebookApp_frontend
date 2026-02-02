import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../models/post.dart';

class PostCard extends StatefulWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState()=>_PostCardState();
}
class _PostCardState extends State<PostCard>{
  bool isLiked=false;

  @override
  Widget build(BuildContext context) {
   return Card(
     margin: const EdgeInsets.symmetric(vertical: 8,horizontal: 12),
     elevation: 3,
     shape: RoundedRectangleBorder(
       borderRadius: BorderRadius.circular(12),
   ),
     child: Column(
       crossAxisAlignment: CrossAxisAlignment.start,
       children: [
         _buildHeader(),
      if (widget.post.caption.isNotEmpty) _buildCaption(),
      if (widget.post.imageUrls.isNotEmpty) _buildImages(),
      _buildActions(),
       ],
     ),
   );
  }

  Widget _buildHeader() {
    return ListTile(
      leading: const CircleAvatar(
        child: Icon(Icons.person),
      ),
      title: const Text(
        "User",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(widget.post.createdAt),
      trailing: const Icon(Icons.more_horiz),
    );
  }


  Widget _buildCaption() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Text(widget.post.caption),
    );
  }

  Widget _buildImages() {
    return AspectRatio(
      aspectRatio: 1 / 1,
      child: PageView.builder(
        itemCount: widget.post.imageUrls.length,
        itemBuilder: (context, index) {
          final imageUrl = widget.post.imageUrls[index];

          return ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              width: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return const Center(child: CircularProgressIndicator());
              },
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(
                    Icons.broken_image,
                    size: 40,
                    color: Colors.grey,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }


  Widget _buildActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          _expandedAction(
            icon: isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
            label: "Like",
            color: isLiked ? Colors.blue : Colors.grey,
            onTap: () {
              setState(() {
                isLiked = !isLiked;
              });
            },
          ),
          _expandedAction(
            icon: Icons.comment_outlined,
            label: "Comment",
            onTap: () {},
          ),
          _expandedAction(
            icon: Icons.share_outlined,
            label: "Share",
            onTap: () {},
          ),
          IconButton(
            icon: const Icon(Icons.bookmark_border),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _expandedAction({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color color = Colors.grey,
  }) {
    return Expanded(
      child: TextButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 18, color: color),
        label: Text(
          label,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

}