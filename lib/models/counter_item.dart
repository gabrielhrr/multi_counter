import 'dart:typed_data';

class CounterItem {
  String title;
  int count;
  String notes;
  Uint8List? image; // armazena bytes da imagem

  CounterItem({this.title = '', this.count = 0, this.notes = '', this.image});
}
