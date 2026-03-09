// async programming - comparing sequential vs parallel execution

// simulating api calls with Future.delayed
Future<String> fetchUser() async {
  await Future.delayed(Duration(seconds: 1));
  return "User Fetched";
}

Future<String> fetchPosts() async {
  await Future.delayed(Duration(seconds: 2));
  return "Posts Fetched";
}

Future<String> fetchComments() async {
  await Future.delayed(Duration(seconds: 3));
  return "Comments Fetched";
}

Future<void> main() async {
  // sequential - each one waits for the previous to finish (1+2+3 = 6 sec)
  Stopwatch stopwatch = Stopwatch()..start();
  var user = await fetchUser();
  var posts = await fetchPosts();
  var comments = await fetchComments();
  stopwatch.stop();
  print("Sequential:");
  print(user);
  print(posts);
  print(comments);
  print("Time: ${stopwatch.elapsed.inSeconds} seconds\n");

  // parallel - all three start at the same time (only takes ~3 sec)
  Stopwatch stopwatch2 = Stopwatch()..start();
  var results = await Future.wait([fetchUser(), fetchPosts(), fetchComments()]);
  stopwatch2.stop();
  print("Parallel:");
  print(results);
  print("Time: ${stopwatch2.elapsed.inSeconds} seconds");
}
