import 'package:flutter/material.dart';

void main(){
  runApp(ListviewBasic());
}

class ListviewBasic extends StatelessWidget {

  const ListviewBasic({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('ListView 기본 실습'),
        ),
        body: const _ListViewBasic(),
      ),
    );
  }
}

class _ListViewBasic extends StatelessWidget {
  const _ListViewBasic({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Text('ListView 실습'),

        // 수정된 부분: for문 블록 {} 제거 및 Container 소괄호 () 사용
        for(int i = 0; i < 5; i++)
          Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.all(10),
            height: 100,
            decoration: BoxDecoration(
              color: Colors.blue[100],
              border: Border.all(
                width: 1,
                color: Colors.black,
              ),
            ),
          ),

        for(int i = 0; i < 10; i++)
        ListTile(
          leading: CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage('https://picsum.photos/id/237/200/300'),
          ),
          title: const Text('ListTile 제목'),
          subtitle:  const Text('ListTile 내용'),
          trailing:  const Icon(Icons.menu),
          onTap: () {
            print('클릭!');
          },
        ),

      ],
    );
  }
}