// simulates fetching user data and posts from an API

Future<Map<String, dynamic>> fetchUser(int id) async {
  // throw if invalid id
  if (id < 0) {
    throw Exception("Wrong user ID: $id");
  }
  await Future.delayed(Duration(seconds: 1));
  return {"id": id, "name": "User $id"};
}

Future<List<String>> fetchUserPosts(int userId) async {
  await Future.delayed(Duration(milliseconds: 500));
  return ["Post 1 by User $userId", "Post 2 by User $userId"];
}

void main() async {
  // first fetch a valid user, then get their posts
  try {
    print("fetching user...");
    Map<String, dynamic> user = await fetchUser(1);
    print("user fetched: $user");
    print("fetching posts...");
    List<String> posts = await fetchUserPosts(user["id"]);
    print("posts fetched: $posts");
  } catch (e) {
    print("Error: $e");
  } finally {
    print("operation completed");
  }

  // now try an invalid id to see the error handling
  try {
    print("fetching invalid user...");
    await fetchUser(-1);
  } catch (e) {
    print("Error: $e");
  } finally {
    print("operation completed");
  }
}
