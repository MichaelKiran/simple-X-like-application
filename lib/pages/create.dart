import 'package:flutter/material.dart';
import 'package:flutter_app/providers/tweet_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CreateTweet extends ConsumerWidget {
  const CreateTweet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    TextEditingController _tweetController = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: Text("Post A Tweet")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              maxLines: 4,
              maxLength: 280,
              decoration: InputDecoration(border: OutlineInputBorder()),
              controller: _tweetController),
          ),
          TextButton(onPressed: (){
            ref.read(tweetProvider).postTweet(_tweetController.text);
            Navigator.pop(context);
          }, child: Text(  "Post Tweet"))
        ],),
      ),
    );
  }
}