import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class DashboardPage extends StatefulWidget {
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // exact image URLs used (Unsplash)
  final List<Map<String, dynamic>> pics = [
    {
      'title': 'Mountains',
      'url': 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=800',
      'rating': 4.2
    },
    {
      'title': 'City',
      'url': 'https://images.unsplash.com/photo-1467269204594-9661b134dd2b?w=800',
      'rating': 3.8
    },
    {
      'title': 'Beach',
      'url': 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800',
      'rating': 4.7
    },
    {
      'title': 'Forest',
      'url': 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=800&ixlib=rb-1.2.1',
      'rating': 4.0
    },
    {
      'title': 'Night Sky',
      'url': 'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?w=800',
      'rating': 4.9
    },
  ];

  int _currentIndex = 0;

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    
    _pages.add(_homeGrid());
    _pages.add(_profilePage());
    _pages.add(Center(child: Text('View - go to Users from button')));
  }

  Widget _homeGrid() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: GridView.builder(
        itemCount: pics.length,
        gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, childAspectRatio: 0.85),
        itemBuilder: (ctx, i) {
          final p = pics[i];
          return Card(
            elevation: 4,
            child: Column(
              children: [
                Expanded(
                  child: Image.network(
                    p['url'],
                    fit: BoxFit.cover,
                    width: double.infinity,
                    loadingBuilder: (c, child, progress) {
                      if (progress == null) return child;
                      return Center(child: CircularProgressIndicator());
                    },
                  ),
                ),
                ListTile(
                  title: Text(p['title']),
                  subtitle: Row(
                    children: [
                      RatingBarIndicator(
                        rating: (p['rating'] as double),
                        itemBuilder: (context, index) => Icon(Icons.star, color: Colors.amber),
                        itemCount: 5,
                        itemSize: 18.0,
                        direction: Axis.horizontal,
                      ),
                      SizedBox(width: 8),
                      Text(p['rating'].toString()),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _profilePage() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(radius: 50, backgroundImage: NetworkImage(pics[0]['url'])),
          SizedBox(height: 8),
          Text('Demo User', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 6),
          Text('user@example.com'),
        ],
      ),
    );
  }

  void _goToUsers() {
    Navigator.of(context).pushNamed('/users');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        actions: [
          IconButton(onPressed: _goToUsers, icon: Icon(Icons.people)),
          SizedBox(width: 6)
        ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) {
          setState(() => _currentIndex = i);
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.visibility), label: 'View'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToUsers,
        child: Icon(Icons.person_search),
        tooltip: 'View Users',
      ),
    );
  }
}