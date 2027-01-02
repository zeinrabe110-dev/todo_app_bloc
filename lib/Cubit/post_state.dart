class PostState {}

class Postloding extends PostState {}

class Postloded extends PostState {
  List<dynamic> post;
  Postloded(this.post);
}

class PostError extends PostState {
  final String message;
  PostError(this.message);
}
