import 'package:flutter/material.dart';

class CustomListView extends StatefulWidget {
   CustomListView({super.key});

  @override
  State<CustomListView> createState() => _CustomListViewState();
}

class _CustomListViewState extends State<CustomListView> {
 final List<list> _lists = [
    list('HomePage', 'This is a description for item 1.', Icons.home),
    list('SearchPage', 'This is a description for item 2.', Icons.search),
    list('SettingPage', 'This is a description for item 3.', Icons.settings),
    list('AccountPage', 'This is a description for item 4.', Icons.person),
    list('riting', 'This is a description for item 4.', Icons.star),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.separated(
          separatorBuilder: (context, index) {
            return SizedBox(height: 10);
          },
          itemCount: _lists.length,
          itemBuilder: (context, index) {
            return Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      // إضافة التدرج اللوني
                      begin: Alignment.centerLeft, // بداية التدرج من اليسار
                      end: Alignment.centerRight, // نهاية التدرج إلى اليمين
                      colors: [
                        Color.fromARGB(255, 180, 190, 214),
                        Color.fromARGB(255, 143, 167, 224),
                        Color.fromARGB(255, 34, 59, 102),
                      ],
                    ),

                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ListTile(
                    leading: Icon(_lists[index].icon),
                    title: Text(_lists[index].title),
                    subtitle: Text(_lists[index].subtitle),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class list {
  final String title;
  final String subtitle;
  final IconData icon;
  list(this.title, this.subtitle, this.icon);
}
