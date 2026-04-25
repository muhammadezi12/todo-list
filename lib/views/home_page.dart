import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/todo_controller.dart';
import '../models/todo.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<TodoController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: Column(
        children: [
          // Header Area
          Container(
            padding: const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 30),
            decoration: const BoxDecoration(
              color: const Color.fromARGB(255, 183, 58, 116),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'To-Do Manager',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    PopupMenuButton<FilterOption>(
                      icon: const Icon(Icons.filter_list, color: Colors.white),
                      onSelected: ctrl.setFilter,
                      itemBuilder: (_) => [
                        const PopupMenuItem(value: FilterOption.all, child: Text("Semua")),
                        const PopupMenuItem(value: FilterOption.active, child: Text("Aktif")),
                        const PopupMenuItem(value: FilterOption.completed, child: Text("Selesai")),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Stats Cards
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatCard('Total', ctrl.totalCount.toString(), Icons.list_alt),
                    _buildStatCard('Aktif', ctrl.activeCount.toString(), Icons.assignment_late_outlined),
                    _buildStatCard('Selesai', ctrl.completedCount.toString(), Icons.check_circle_outline),
                  ],
                ),
              ],
            ),
          ),
          
          // List Area
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Daftar Tugas',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 183, 58, 116)),
                  ),
                  const SizedBox(height: 15),
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: ctrl.todos.length,
                      itemBuilder: (context, index) {
                        final todo = ctrl.todos[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          child: ListTile(
                            leading: Checkbox(
                              value: todo.completed,
                              shape: const CircleBorder(),
                              onChanged: (_) => ctrl.toggleTodo(todo.id),
                            ),
                            title: Row(
                              children: [
                                if (todo.isImportant) 
                                  const Icon(Icons.priority_high, color: Colors.red, size: 18),
                                const SizedBox(width: 5),
                                Text(
                                  todo.title,
                                  style: TextStyle(
                                    decoration: todo.completed ? TextDecoration.lineThrough : null,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                              onPressed: () => ctrl.removeTodo(todo.id),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/add'),
        backgroundColor: const Color.fromARGB(255, 183, 58, 116),
        label: const Text('Tambah Tugas', style: TextStyle(color: Colors.white)),
        icon: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildStatCard(String label, String count, IconData icon) {
    return Container(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 5),
          Text(count, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }
}