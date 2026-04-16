import 'package:flutter/material.dart';

void main(){
  runApp(GridViewBasic());
}

class GridViewBasic extends StatelessWidget {

  const GridViewBasic({super.key});

  @override
  Widget build(BuildContext context) {


    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('GridView 기본 실습')
        ),
        body: null,
      ),
    );
  }
}

class _GridViewBasic extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    List<UserDTO> dtolist = [
      UserDTO('a101', '김유신', '1990-12-03', 25, 'https://picsum.photos/seed/picsum/200/300'),
      UserDTO('a102', '김춘추', '1991-12-01', 24, 'https://picsum.photos/seed/picsum/200/300'),
      UserDTO('a103', '강감찬', '1992-12-05', 23, 'https://picsum.photos/seed/picsum/200/300'),
      UserDTO('a104', '장보고', '1993-12-07', 22, 'https://picsum.photos/seed/picsum/200/300'),
      UserDTO('a105', '이순신', '1994-12-09', 21, 'https://picsum.photos/seed/picsum/200/300'),
    ];

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,        // 한 줄에 표시할 아이콘 갯수
        crossAxisSpacing: 10,     // 어아탬 가로 간격
        mainAxisSpacing: 10,      // 아이템 세로 간격
        childAspectRatio: 1/1.5,  // 아이템 가로 세로 비율
      ),
      itemCount: dtolist.length,
      itemBuilder: (context, index){
        final avatar = dtolist[index].avatar;
        return InkWell( // GestureDetector 보다 inkWell 사용을 권장함
          child: Card(
            child: Image.network(
              'https://picsum.photos/seed/picsum/200/300',
              fit: BoxFit.cover
            ),
          ),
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