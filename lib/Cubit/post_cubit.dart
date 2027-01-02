import 'dart:convert';

import 'package:my_app4/Cubit/post_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class PostCubit extends Cubit<PostState> {
  PostCubit() : super(Postloding());

  Future fetchPosts() async {
    print("befor");
    emit(Postloding());
    try {
      final respons = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/posts"),
      );
      if (respons.statusCode == 200) {
        final List post = json.decode(respons.body);
        print("After");
        emit(Postloded(post));
      }
    } catch (e) {
      print("error");
      emit(PostError("ERROR $e"));
    }
  }
}
