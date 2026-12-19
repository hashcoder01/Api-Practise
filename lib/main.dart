
import 'dart:convert';

import 'package:api_prac/Model/PostModel.dart';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHome(),
    );
  }
}

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {

  String link = "https://jsonplaceholder.typicode.com/posts";

  bool loading = false;

  List<PostModel> postList = [];

  Future<void> getData() async {

    setState(() {
      loading = true;
    });

    postList.clear();

    try {
      final response = await http.get(Uri.parse(link));

      if (response.statusCode == 200) {

        var data = jsonDecode(response.body);

        for (var a in data) {

          PostModel postModel = PostModel(
            userId: a['userId'],
            id: a['id'],
            title: a['title'],
            body: a['body'],
          );

          postList.add(postModel);
        }

      } else {
        debugPrint("API Error: ${response.statusCode}");
      }

    } catch (e) {
      debugPrint(e.toString());

    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Home'),
      ),

      body: loading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : Column(
        children: [

          Center(
            child: ElevatedButton(
              onPressed: getData,
              child: const Text("API Button"),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: postList.length,
              itemBuilder: (context, index) {

                var b = postList[index];

                return ListTile(
                  title: Text(
                    b.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),

                  subtitle: Text(b.body),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
