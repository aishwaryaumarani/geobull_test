import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  List<String> item = [];
  bool isLoading = false;
  int items = 100;
  int page = 10;

  @override
  void initState() {
    super.initState();
    _loadMore();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 100 && !isLoading) {
        _loadMore();
      }
    });


  }

  void _loadMore() {
    if (item.length >= items) return;
    setState(() => isLoading = true
    );

    Future.delayed(Duration(milliseconds: 500), () {
    final nextItem = List.generate(
      page,
      (index) => '${item.length + index }',
    );

    setState(() {
      item.addAll(nextItem);
      isLoading = false;
    });
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.position.maxScrollExtent <= 0 && item.length < items) {
        _loadMore();
      }
    });
  }


  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("List"))),
      body: ListView.builder(
        controller: _scrollController,
        physics: AlwaysScrollableScrollPhysics(),

        itemCount: item.length + 1,   //(isLoading ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < item.length) {
            return ListTile(
              leading: CircleAvatar(child: Text(item[index])),
              title: Text("Item ${index + 1}"),
            );
          } else {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(child: CircularProgressIndicator()),
            );          }
        },
      ),
    );
  }
}
