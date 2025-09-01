import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:multi_counter/models/counter_item.dart';

class CounterWidget extends StatefulWidget {
  final CounterItem counter;
  final int index;
  final int totalCount;
  final VoidCallback onRemove;

  const CounterWidget({
    super.key,
    required this.counter,
    required this.index,
    required this.totalCount,
    required this.onRemove,
  });

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  late TextEditingController titleController;
  late TextEditingController notesController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.counter.title);
    notesController = TextEditingController(text: widget.counter.notes);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      key: widget.key,
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.grey[200]),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        spacing: 16,
        children: [
          Row(
            spacing: 8,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.remove, color: Colors.black87, size: 24),
                onPressed: () {
                  setState(() {
                    if (widget.counter.count > 0) widget.counter.count--;
                  });
                },
              ),
              SizedBox(
                width: 36,
                child: Text(
                  textAlign: TextAlign.center,
                  '${widget.counter.count}',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add, color: Colors.black87, size: 24),
                onPressed: () {
                  setState(() {
                    widget.counter.count++;
                  });
                },
              ),
            ],
          ),

          SizedBox(
            width: 100,
            child: TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Título'),
              onChanged: (v) => widget.counter.title = v,
            ),
          ),
          SizedBox(
            width: 120,
            child: TextField(
              controller: notesController,
              decoration: const InputDecoration(labelText: 'Obs'),
              style: const TextStyle(fontSize: 14),
              onChanged: (v) => widget.counter.notes = v,
            ),
          ),
          Row(
            spacing: 8,
            children: [
              if (widget.counter.image != null)
                Image.memory(
                  widget.counter.image!,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  alignment: FractionalOffset.topCenter,
                ),
              if (widget.counter.image != null)
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.redAccent),
                  onPressed: () {
                    setState(() {
                      widget.counter.image = null;
                    });
                  },
                ),
              IconButton(
                icon: const Icon(Icons.attach_file, color: Colors.blueAccent),
                onPressed: () async {
                  final result = await FilePicker.platform.pickFiles(type: FileType.image);
                  if (result != null && result.files.single.bytes != null) {
                    setState(() {
                      widget.counter.image = result.files.single.bytes!;
                    });
                  }
                },
              ),
            ],
          ),
          if (widget.totalCount > 1)
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
              onPressed: widget.onRemove,
            ),
        ],
      ),
    );
  }
}
