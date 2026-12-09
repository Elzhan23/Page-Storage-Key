import 'package:flutter/material.dart';

String _pageTitle = 'Page Storage Key';

final _bucketGlobal = PageStorageBucket();

class PersistPageStorageKeyPage extends StatefulWidget {
  PersistPageStorageKeyPage({super.key});

  @override
  State<PersistPageStorageKeyPage> createState() =>
      _PersistPageStorageKeyPageState();
}

class _PersistPageStorageKeyPageState extends State<PersistPageStorageKeyPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_pageTitle), centerTitle: true),
      body: PageStorage(
        bucket: _bucketGlobal,
        child: PageView.builder(
          itemCount: 3,
          itemBuilder: (context, index) {
            switch (index) {
              case 0:
                return Container(
                  color: Colors.grey[700],
                  child: _ListPage(key: PageStorageKey('FirstPage')),
                );
              case 1:
                return Container(
                  color: Colors.black,
                  child: Center(
                    child: Text('Blank Page', style: TextStyle(fontSize: 50)),
                  ),
                );
              case 2:
                return Container(
                  color: Colors.grey[700],
                  child: _GridPage(key: PageStorageKey('ThirdPage')),
                );
              default:
                throw StateError('Unexpected page index: $index');
            }
          },
        ),
      ),
    );
  }
}

class _ListPage extends StatelessWidget {
  _ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 100,
      itemBuilder: (context, int index) {
        return Padding(
          padding: EdgeInsets.all(10.0),
          child: Text('Element - ${index + 1}', style: TextStyle(fontSize: 30)),
        );
      },
    );
  }
}

class _GridPage extends StatelessWidget {
  _GridPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: 100,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      itemBuilder: (context, index) => GridTile(
        child: Center(
          child: Text('Grid item ${index + 1}', style: TextStyle(fontSize: 24)),
        ),
      ),
    );
  }
}
