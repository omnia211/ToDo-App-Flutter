import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/tasks_provider.dart';
import '../providers/auth_provider.dart';
import '../providers/theme_provider.dart';
import 'add_task_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String filter = "All";

  @override

  Widget build(BuildContext context) {

    final tasksProvider = Provider.of<TasksProvider>(context);
    final auth = Provider.of<AuthProvider>(context);
    tasksProvider.setUid(auth.user.uid);

    final tasks = tasksProvider.tasks.where((task) {
      if (filter == "Active") return !task.isDone;
      if (filter == "Completed") return task.isDone;
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,


      appBar: AppBar(
        elevation: 0,
        backgroundColor: Theme.of(context).cardColor,

        title: Text(
          "My Tasks",
          style: TextStyle(
            color: Theme.of(context).textTheme.bodyLarge!.color,
            fontSize: 30,
            fontFamily: "Caveat",
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.logout, color: Theme.of(context).textTheme.bodyLarge!.color),
            onPressed: () {
              auth.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.dark_mode,
              color: Theme.of(context).iconTheme.color,
            ),
            onPressed: () {
              Provider.of<ThemeProvider>(context, listen: false).toggleTheme();
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [

            // ----------------  FILTER BUTTONS LIKE THE SCREENSHOT ----------------
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: ["All", "Active", "Completed"].map((f) {
                final bool isSelected = f == filter;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: GestureDetector(
                    onTap: () => setState(() => filter = f),
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 250),
                      padding:
                      EdgeInsets.symmetric(horizontal: 26, vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Color(0xFF6A3EA1)
                            : Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Text(
                        f,
                        style: TextStyle(
                          fontSize: 18,
                          color: isSelected
                              ? Colors.white
                              : Theme.of(context).textTheme.bodyLarge!.color,
                          fontFamily: "Caveat",
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            SizedBox(height: 16),

            // ---------------- TASK LIST ----------------
            Expanded(
              child: tasks.isEmpty
                  ? Center(
                child: Text(
                  "No tasks yet.\nTap + to add one!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Theme.of(context).textTheme.bodyMedium!.color,
                    fontSize: 18,
                    fontFamily: "Caveat",
                  ),
                ),
              )
                  : ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  return AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    margin: EdgeInsets.only(bottom: 16),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,

                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Checkbox Styled
                        GestureDetector(
                          onTap: () => tasksProvider.toggle(task),
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xFF6A3EA1),
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(6),
                              color: task.isDone
                                  ? Color(0xFF6A3EA1)
                                  : Colors.transparent,
                            ),
                            child: task.isDone
                                ? Icon(Icons.check,
                                color: Colors.white, size: 20)
                                : null,
                          ),
                        ),

                        SizedBox(width: 16),

                        Expanded(
                          child: Text(
                            task.title,
                            style: TextStyle(
                              fontSize: 22,
                              fontFamily: "Caveat",
                              decoration: task.isDone
                                  ? TextDecoration.lineThrough
                                  : null,
                              color: task.isDone
                                  ? Colors.grey
                                  : Theme.of(context).textTheme.bodyLarge!.color,
                            ),
                          ),
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: Container(
        width: 70,
        height: 70,
        child: FloatingActionButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: Color(0xFF6A3EA1),
          child: Icon(Icons.add, size: 32),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AddTaskScreen()),
            );
          },
        ),
      ),
    );

  }
}

