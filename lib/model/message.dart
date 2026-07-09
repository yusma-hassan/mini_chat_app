
class Message{
 final String name;
 final String text;
 final DateTime time;

 Message({required this.name,required this.text,required this.time});

 Message copywith({
  String ? name ,
  String ?text,
 DateTime ?time

 }){
  return Message(name: name ?? this.name, text: text ?? this.text, time: time ?? this.time);
 }


}
