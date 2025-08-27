import 'package:belajargetx/app/data/models/post.dart';
import 'package:belajargetx/app/services/post_servis.dart';
import 'package:get/get.dart';

class PostController extends GetxController {
  final PostService _postService = Get.put<PostService>(PostService());

  RxList posts = <Post>[].obs;
  RxBool isLoading = true.obs;
  RxString errorMessage = ''.obs;

  get fetchPosts => null;

  @override
  void onInit() {
    super.onInit();
    fetchPost();
  }

  void fetchPost() async {
    try {
      isLoading(true);
      errorMessage('');
      final response = await _postService.fetchPosts();
      if (response.statusCode == 200) {
        var data = response.body!
        .map((postJson) => Post.fromJson(postJson))
        .toList();
        posts.assignAll(data);
      } else {
        errorMessage('Error: ${response.statusText}');
      }
    } catch (e) {
      isLoading(false);
      errorMessage('Error: $e');
    } finally {
      isLoading(false);
    }
  }
}