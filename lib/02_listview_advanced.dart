import 'package:flutter/material.dart';

void main(){
  runApp(ListviewAdvanced());
}

class ListviewAdvanced extends StatelessWidget{

  const ListviewAdvanced({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('ListView 고급 실습'),
        ),
        body: _ListViewadvanced(),
      ),
    );
  }
}

class _ListViewadvanced extends StatelessWidget {


  @override
  Widget build(BuildContext context) {

    List<UserDTO> dtolist = [
      UserDTO('a101', '김유신', '1990-12-03', 25, 'https://picsum.photos/seed/picsum/200/300'),
      UserDTO('a102', '김춘추', '1991-12-01', 24, 'https://picsum.photos/seed/picsum/200/300'),
      UserDTO('a103', '강감찬', '1992-12-05', 23, 'https://picsum.photos/seed/picsum/200/300'),
      UserDTO('a104', '장보고', '1993-12-07', 22, 'https://picsum.photos/seed/picsum/200/300'),
      UserDTO('a105', '이순신', '1994-12-09', 21, 'https://picsum.photos/seed/picsum/200/300'),
    ];

    return ListView.separated(
      itemCount: dtolist.length,
      itemBuilder: (context, index){
        return ListTile(
          leading: CircleAvatar(
            radius: 10,
            backgroundImage: NetworkImage('https://picsum.photos/seed/picsum/200/300'),
          ),
          title: Text('${dtolist[index].name}(${dtolist[index].userid})'),
          subtitle: Text('${dtolist[index].age}세 (${dtolist[index].birth})'),
          trailing: const Icon(Icons.more_vert),
          onTap: () {
            final user = dtolist[index];
            // print('클릭!');
            showDialog(
              context: context, 
              builder: (context){
                return AlertDialog(
                  title: Text('${user.name} 정보'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: NetworkImage(user.avatar),
                      ),
                      Text('아이디 : ${user.userid}'),
                      Text('이름 : ${user.name}'),
                      Text('나이 : ${user.age}'),
                      Text('생년월일 : ${user.birth}'),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: (){
                        Navigator.pop(context);
                      },
                      child: const Text('닫기'),
                    )
                  ],
                );
              }
            );
          },
        );
      },
      separatorBuilder: (BuildContext context, int index){ // 목록 아이템 구분선
        return Divider();
      },
    );
  }
}

class UserDTO{

  String userid;
  String name;
  String birth;
  int age;
  String avatar;

  UserDTO(this.userid, this.name, this.birth, this.age, this.avatar);
}