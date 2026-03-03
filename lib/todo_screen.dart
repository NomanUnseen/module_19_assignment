import 'package:flutter/material.dart';
import 'todo_model.dart';
import 'api_service.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final ApiService _api = ApiService();
  Future<List<Todo>>? _todoFuture;

  @override
  void initState() {
    super.initState();
    _todoFuture = _api.getTodos();
  }

  void _refreshData() {
    setState(() {
      _todoFuture = _api.getTodos();
    });
  }

  // Use a pop-up dialog for editing.
  void _showEditDialog(Todo todo) {
    final titleController = TextEditingController(text: todo.title);
    final descController = TextEditingController(text: todo.description);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Todo"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: "Title")),
            TextField(controller: descController, decoration: const InputDecoration(labelText: "Description")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () async {
              await _api.updateTodo(todo.id!, titleController.text, descController.text);
              Navigator.pop(context);
              _refreshData();
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("REST API CRUD"),
        actions: [IconButton(onPressed: _refreshData, icon: const Icon(Icons.refresh))],
      ),
      body: FutureBuilder<List<Todo>>(
        future: _todoFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) return Center(child: Text("Error: ${snapshot.error}"));
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No data found!"));
          }

          final todos = snapshot.data!;
          return ListView.builder(
            itemCount: todos.length,
            itemBuilder: (context, index) {
              final item = todos[index];
              return ListTile(
                title: Text(item.title),
                subtitle: Text(item.description),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _showEditDialog(item), // The dialog will open.
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await _api.deleteTodo(item.id!);
                        _refreshData();
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // We could show a dialog while adding if we want, but for now it will happen directly.
          await _api.addTodo("New Task", "Description here");
          _refreshData();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}