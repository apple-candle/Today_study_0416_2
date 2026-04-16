import 'package:flutter/material.dart';

void main(){
  runApp(PageviewWidget());
}

class PageviewWidget extends StatelessWidget {
  
  const PageviewWidget({super.key});


  @override
  Widget build(BuildContext context) {

    List<UserDTO> dtolist = [
      UserDTO('a101', '김유신', '1990-12-03', 25, 'https://picsum.photos/seed/picsum/200/300'),
      UserDTO('a102', '김춘추', '1991-12-01', 24, 'https://picsum.photos/seed/picsum/200/300'),
      UserDTO('a103', '강감찬', '1992-12-05', 23, 'https://picsum.photos/seed/picsum/200/300'),
      UserDTO('a104', '장보고', '1993-12-07', 22, 'https://picsum.photos/seed/picsum/200/300'),
      UserDTO('a105', '이순신', '1994-12-09', 21, 'https://picsum.photos/seed/picsum/200/300'),
    ];

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('PageView 위젯 실습'),
        ),
        body: PageView.builder(
          itemBuilder: (context, index) {
            final user = dtolist[index];
            return Container(
              // color: Colors.primaries[index % Colors.primaries.length],
              decoration: BoxDecoration(
                border: Border.all(width: 1)
              ),
              child: Center(
                // child: Text('${index + 1} 페이지'),
                child: Column(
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
              ),
            );
          },
        ),
      ),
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