import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/post_provider.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<PostProvider>(context, listen: false).fetchPosts());
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PostProvider>(context);

    if (provider.errorMessage.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(provider.errorMessage),
            backgroundColor: Colors.red,
          ),
        );
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("News App"),
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.pink],
            ),
          ),
        ),
      ),

      body: Column(
        children: [
          // 🔍 SEARCH BOX
          Padding(
            padding: EdgeInsets.all(12),
            child: TextField(
              onChanged: provider.search,
              decoration: InputDecoration(
                hintText: "Search news...",
                prefixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[200],
                contentPadding: EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Expanded(
            child: provider.isLoading
                ? Center(child: CircularProgressIndicator())
                : provider.filteredPosts.isEmpty
                ? Center(
              child: Text(
                "Không có bài viết nào",
                style: TextStyle(fontSize: 16),
              ),
            )
                : RefreshIndicator(
              onRefresh: () async {
                await provider.fetchPosts();

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Đã cập nhật tin mới"),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
              child: ListView.builder(
                physics: AlwaysScrollableScrollPhysics(), // ✅ FIX
                itemCount: provider.filteredPosts.length,
                itemBuilder: (context, index) {
                  final post = provider.filteredPosts[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DetailScreen(post: post),
                        ),
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          )
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Stack(
                          children: [
                            Image.network(
                              "https://picsum.photos/400/200?random=${post.id}",
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),

                            // 🌫 OVERLAY
                            Container(
                              height: 180,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.black54,
                                    Colors.transparent
                                  ],
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                ),
                              ),
                            ),

                            Positioned(
                              bottom: 10,
                              left: 10,
                              right: 10,
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    post.title,
                                    maxLines: 2,
                                    overflow:
                                    TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight:
                                      FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    post.body,
                                    maxLines: 2,
                                    overflow:
                                    TextOverflow.ellipsis,
                                    style: TextStyle(
                                        color: Colors.white70),
                                  ),
                                ],
                              ),
                            ),

                            Positioned(
                              top: 10,
                              right: 10,
                              child: Consumer<PostProvider>(
                                builder: (_, provider, __) {
                                  final isFav = provider
                                      .favorites
                                      .contains(post);

                                  return GestureDetector(
                                    onTap: () {
                                      provider
                                          .toggleFavorite(post);

                                      ScaffoldMessenger.of(
                                          context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(isFav
                                              ? "Đã bỏ yêu thích"
                                              : "Đã thêm vào yêu thích"),
                                          duration:
                                          Duration(seconds: 1),
                                        ),
                                      );
                                    },
                                    child: CircleAvatar(
                                      backgroundColor:
                                      Colors.white,
                                      child: Icon(
                                        isFav
                                            ? Icons.favorite
                                            : Icons
                                            .favorite_border,
                                        color: Colors.red,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}