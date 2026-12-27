import 'package:flutter/material.dart';

Future<bool?> showDeleteDiolog(BuildContext context) async {
  return await showDialog<bool>(
    context: context,
    builder: (_) => AlertDialog(
      title: Text('delete Note'),

      content: Text('are you sure do you want to delete this note❓'),

      actions: [
        TextButton.icon(
          onPressed: () => Navigator.pop(context, false),
          label: Text('Cancel'),
          icon: Icon(Icons.cancel),
        ),
        TextButton.icon(
          onPressed: () => Navigator.pop(context, true),
          label: Text('delete'),
          icon: Icon(Icons.delete),
        ),
      ],
    ),
  );
}
