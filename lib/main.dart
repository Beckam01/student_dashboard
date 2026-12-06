import 'package:material_ui/material_ui.dart';

void main() => runApp(
  const MaterialApp(debugShowCheckedModeBanner: false, home: Dashboard()),
);

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FC),
      body: SafeArea(
        // The whole page scrolls vertically
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header
              header(),

              // 2. Statistics Row
              title('Overview'),
              Row(
                children: [
                  stat(Icons.menu_book, '6', 'Courses'),
                  stat(Icons.assignment, '3', 'Due'),
                  stat(Icons.star, '3.75', 'GPA'),
                  stat(Icons.event_available, '92%', 'Attendance'),
                ],
              ),

              // 3. Quick Actions Grid
              title('Quick Actions'),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  action(Icons.calendar_month, 'Schedule'),
                  action(Icons.local_library, 'Library'),
                  action(Icons.school, 'Grades'),
                  action(Icons.chat, 'Messages'),
                ],
              ),

              // 4. Recent Activity
              title('Recent Activity'),
              activity(
                Icons.upload,
                'Submitted Mobile Dev Assignment 3',
                '2 hours ago',
              ),
              activity(
                Icons.workspace_premium,
                'New Grade Published',
                'Yesterday',
              ),
              activity(
                Icons.campaign,
                'New Announcement Available',
                '2 days ago',
              ),
              activity(Icons.mail, 'Message Received', '3 days ago'),

              // 5. My Courses (scrolls sideways)
              title('My Courses'),
              SizedBox(
                height: 210,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    course(
                      'Mobile App Development',
                      'Mr. Abebe',
                      Colors.deepPurple,
                      Icons.smartphone,
                    ),
                    course(
                      'Database Systems',
                      'Mrs. Hana',
                      Colors.teal,
                      Icons.storage,
                    ),
                    course(
                      'Web Development',
                      'Mr. Dawit',
                      Colors.orange,
                      Icons.language,
                    ),
                    
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget header() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('WEL COME', style: TextStyle(fontSize: 18, color: Colors.grey)),
          Text(
            'HEY',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      const CircleAvatar(
        radius: 32,
        backgroundImage: AssetImage('asset/anime.jpg'),
      ),
    ],
  );
}

Widget title(String text) {
  return Padding(
    padding: const EdgeInsets.only(top: 24, bottom: 12),
    child: Text(
      text,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    ),
  );
}

Widget stat(IconData icon, String value, String label) {
  return Expanded(
    child: Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          children: [
            Icon(icon, color: Colors.deepPurple),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget action(IconData icon, String name) {
  return Card(
    color: Colors.white,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 48, color: Colors.deepPurple),
        const SizedBox(height: 10),
        Text(
          name,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ],
    ),
  );
}

Widget activity(IconData icon, String text, String time) {
  return Card(
    color: Colors.white,
    child: ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(time),
    ),
  );
}

Widget course(String name, String instructor, Color color, IconData icon) {
  return SizedBox(
    width: 250,
    child: Card(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 80,
            width: double.infinity,
            color: color,
            child: Icon(icon, size: 40, color: Colors.white),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Instructor: $instructor',
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(value: 5 / 12, color: color),
                const SizedBox(height: 6),
                const Text(
                  'Week 5 of 12',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
