import 'package:flutter/material.dart';

class Task {
  final DateTime date;
  final String title;
  final String status;

  Task({required this.date, required this.title, required this.status});
}

class TaskHistoryList extends StatelessWidget {
  final List<Task> tasks;

  const TaskHistoryList({
    Key? key,
    required this.tasks,
  }) : super(key: key);

  String _formatDate(DateTime dt) {
    return '${dt.day.toString().padLeft(2, '0')}-'
           '${dt.month.toString().padLeft(2, '0')}-'
           '${dt.year}';
  }

  Color _statusColor(String status) {
    final s = status.toLowerCase();
    if (s == 'completed') return Colors.green;
    if (s == 'validated') return Colors.blue;
    return Colors.grey;
  }

  IconData _statusIcon(String status) {
    final s = status.toLowerCase();
    if (s == 'completed') return Icons.check_circle;
    if (s == 'validated') return Icons.verified;
    return Icons.task;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            spreadRadius: 2,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Task History',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return Card(
  color: Colors.white,
  elevation: 1,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(10),
  ),
  margin: const EdgeInsets.symmetric(vertical: 6),
  child: InkWell(
    onTap: () {
  
    },
    borderRadius: BorderRadius.circular(10),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: _statusColor(task.status).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(8),
            child: Icon(
              _statusIcon(task.status),
              color: _statusColor(task.status),
              size: 24,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  _formatDate(task.date),
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Text(
            task.status,
            style: TextStyle(
              color: _statusColor(task.status),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  ),
);

            },
          ),
        ],
      ),
    );
  }
}
