import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/api_service.dart';

class PostProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  List<Post> posts = [];
  List<Post> favorites = [];

  bool isLoading = false;
  String searchQuery = '';
  String errorMessage = ''; // ✅ THÊM BIẾN LỖI

  Future<void> fetchPosts() async {
    isLoading = true;
    errorMessage = ''; // reset lỗi
    notifyListeners();

    try {
      posts = await _api.fetchPosts();
    } catch (e) {
      errorMessage = "Không thể tải dữ liệu. Vui lòng kiểm tra kết nối mạng!";
    }

    isLoading = false;
    notifyListeners();
  }

  void toggleFavorite(Post post) {
    if (favorites.contains(post)) {
      favorites.remove(post);
    } else {
      favorites.add(post);
    }
    notifyListeners();
  }

  List<Post> get filteredPosts {
    if (searchQuery.isEmpty) return posts;
    return posts
        .where((p) =>
        p.title.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();
  }

  void search(String query) {
    searchQuery = query;
    notifyListeners();
  }
}