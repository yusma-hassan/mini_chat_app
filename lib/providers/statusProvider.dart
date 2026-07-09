

import 'package:flutter_riverpod/flutter_riverpod.dart';

final statusProvider = StreamProvider<bool>((ref)async*{
  bool isOnline = true;
  while(true){
      yield isOnline;
      await Future.delayed(Duration(seconds: 3));
      isOnline = !isOnline;


  }
 
  
});