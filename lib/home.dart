import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app4/Cubit/post_cubit.dart';
import 'package:my_app4/Cubit/post_state.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// import 'package:my_app4/widget/home_com.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  void initState() {
    context.read<PostCubit>().fetchPosts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text("Note App"),
      ),
      body: BlocBuilder<PostCubit, PostState>(
        builder: (context, state) {
          if (state is Postloding) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is Postloded) {
            return (ListView.builder(
              itemCount: state.post.length,
              itemBuilder: (context, index) {
                return ListTile(
                  subtitle: Text(state.post[index]['title']),
                  title: Text("${state.post[index]['id']}"),
                );
              },
            ));
          } else if (state is PostError) {
            return InkWell(
              onTap: () {
                context.read<PostCubit>().fetchPosts();
              },
              child: Center(child: Text("Error Try Again")),
            );
          }
          return Text("");
        },
      ),
    );
  }
}
