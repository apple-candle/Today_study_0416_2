import 'package:flutter/material.dart';

void main(){

}

class IndicatorBasic extends StatelessWidget {
  const IndicatorBasic({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Indicator 위젯 실습'),
        ),
        body: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('원형'),
              const SizedBox(height: 10,),
              CircularProgressIndicator(), // 원형 인디케이터

              const SizedBox(height: 10,),
              CircularProgressIndicator(
                strokeWidth: 10,
                valueColor: AlwaysStoppedAnimation(Colors.red),
                value: 1.0, // 진행률 (없으면 무한 회전)
              ),

              const SizedBox(height: 20,),
              const Text('선형'),
              const SizedBox(height: 10,),
              LinearProgressIndicator(),
              const SizedBox(height : 10,),
              LinearProgressIndicator(
                backgroundColor: Colors.green,
                color: Colors.yellow,
                minHeight: 10,
                value: 0.6, // 진행률 (없으면 무한 진행)
              )
            ],
          ),
        ),
      ),
    );
  }
  
}