import 'package:flutter/material.dart';

void main(){

}

class tabbarWidget extends StatelessWidget {
  
  
  const tabbarWidget({super.key});
  
  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('TabBarView 실습'),
            bottom: TabBar(
              tabs: [
                Tab(icon: Icon(Icons.home), text: '홈',),
                Tab(icon: Icon(Icons.star), text: '즐겨찾기',),
                Tab(icon: Icon(Icons.person), text: '프로필',),
                Tab(icon: Icon(Icons.query_builder), text: '프로필',),
              ]
            ),
          ),

          // 아래쪽 앱 버튼
          bottomNavigationBar: Material(
            child: TabBar(
              tabs: [
                Tab(icon: Icon(Icons.home), text: '홈',),
                Tab(icon: Icon(Icons.star), text: '즐겨찾기',),
                Tab(icon: Icon(Icons.person), text: '프로필',),
                Tab(icon: Icon(Icons.query_builder), text: '프로필',),
              ]
            )
          ),
          body: TabBarView(
            children: [
              Center(
                child: Text('홈 1'),
              ),
              Center(
                child: Text('홈 2'),
              ),
              Center(
                child: Text('홈 3'),
              ),
            ]
          ),
        ),
      ),
    );
  }
}