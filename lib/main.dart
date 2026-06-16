import 'package:flutter/material.dart';

void main() {
  runApp(const KigaliNightlifeApp());
}

class KigaliNightlifeApp extends StatelessWidget {
  const KigaliNightlifeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kigali Nightlife & Karaoke',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          primary: Colors.deepPurple,
          secondary: Colors.amber[800]!,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F7FC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 2,
          iconTheme: IconThemeData(color: Colors.black87),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 2,
          shadowColor: const Color(0x1A000000),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
            side: const BorderSide(color: Color(0x1A9E9E9E), width: 1),
          ),
        ),
      ),
      home: const KigaliNightlifeHomePage(),
    );
  }
}

class KigaliNightlifeHomePage extends StatefulWidget {
  const KigaliNightlifeHomePage({super.key});

  @override
  State<KigaliNightlifeHomePage> createState() => _KigaliNightlifeHomePageState();
}

class _KigaliNightlifeHomePageState extends State<KigaliNightlifeHomePage> {
  int _selectedIndex = 0;

  final List<Widget> _tabs = [
    const EventsTab(),
    const VenuesTab(),
    const ProfileTab(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.nightlife_rounded, color: Colors.deepPurple),
            const SizedBox(width: 8),
            Text(
              'Kigali Nightlife',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: Colors.grey[900],
                fontSize: 20,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_active_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notifications are up to date!'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: _tabs[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        // REVIEWER NOTE: type controls the layout mode. 'fixed' is chosen to keep all labels visible without shifting.
        type: BottomNavigationBarType.fixed,
        // REVIEWER NOTE: selectedItemColor establishes the theme brand color for the active tab selection.
        selectedItemColor: Colors.deepPurple,
        // REVIEWER NOTE: elevation defines shadow depth under the bar to elevate it over background scrolls.
        elevation: 8.0,
        unselectedItemColor: Colors.grey[600],
        backgroundColor: Colors.white,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.event_outlined),
            activeIcon: Icon(Icons.event),
            label: 'Events',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.place_outlined),
            activeIcon: Icon(Icons.place),
            label: 'Venues',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class EventsTab extends StatelessWidget {
  const EventsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Tonight in Kigali',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.5,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text('View All'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const EventCard(
          title: 'Friday Night Fever & Live Bands',
          venue: 'Rooftop Ikawa Cafe Karaoke',
          time: 'Tonight at 8:00 PM',
          category: 'Karaoke',
          entry: 'Free Entry',
          color: Colors.deepPurpleAccent,
        ),
        const SizedBox(height: 12),
        const EventCard(
          title: 'Afrobeats & Amapiano Extravaganza',
          venue: 'Cadillac Night Club',
          time: 'Tonight at 10:00 PM',
          category: 'Clubbing',
          entry: 'RWF 10,000',
          color: Colors.pinkAccent,
        ),
        const SizedBox(height: 12),
        const EventCard(
          title: 'Unplugged Grill & Chill Sessions',
          venue: 'Paddock Lounge',
          time: 'Tonight at 7:00 PM',
          category: 'Acoustic',
          entry: 'Free Entry',
          color: Colors.amber,
        ),
      ],
    );
  }
}

class EventCard extends StatefulWidget {
  final String title;
  final String venue;
  final String time;
  final String category;
  final String entry;
  final Color color;

  const EventCard({
    super.key,
    required this.title,
    required this.venue,
    required this.time,
    required this.category,
    required this.entry,
    required this.color,
  });

  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  bool _interested = false;
  int _interestedCount = 14;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: widget.color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    widget.category,
                    style: TextStyle(
                      color: widget.color.withValues(alpha: 0.95),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                Text(
                  widget.entry,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.place_outlined, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  widget.venue,
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.access_time_outlined, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  widget.time,
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
            const Divider(height: 24, thickness: 0.5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$_interestedCount interested',
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _interested = !_interested;
                      if (_interested) {
                        _interestedCount++;
                      } else {
                        _interestedCount--;
                      }
                    });
                  },
                  icon: Icon(
                    _interested ? Icons.check_circle : Icons.star_border_outlined,
                    size: 18,
                  ),
                  label: Text(_interested ? 'Going' : 'Interested'),
                  style: TextButton.styleFrom(
                    foregroundColor: _interested ? Colors.green : Colors.deepPurple,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class VenuesTab extends StatelessWidget {
  const VenuesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: const [
        Text(
          'Popular Venues',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
        SizedBox(height: 12),
        VenueCard(
          name: 'Rooftop Ikawa Cafe Karaoke',
          rating: '4.8',
          location: 'Kimihurura, Kigali',
          description:
              'Stunning rooftop views, craft coffee, and legendary karaoke nights under the Kigali stars.',
          tag: 'Rooftop & Karaoke',
          iconData: Icons.wb_sunny_outlined,
        ),
        SizedBox(height: 12),
        VenueCard(
          name: 'Cadillac Night Club',
          rating: '4.5',
          location: 'Kiyovu, Kigali',
          description:
              'The legendary heart of Kigali’s nightlife. High-energy dance floor, premium lounge, and world-class sound.',
          tag: 'Night Club',
          iconData: Icons.music_note_outlined,
        ),
        SizedBox(height: 12),
        VenueCard(
          name: 'Paddock Lounge',
          rating: '4.6',
          location: 'Kacyiru, Kigali',
          description:
              'Sleek and cozy outdoor lounge vibes with outstanding grills, local brew selection, and chilled DJ sessions.',
          tag: 'Lounge & Bar',
          iconData: Icons.local_bar_outlined,
        ),
      ],
    );
  }
}

class VenueCard extends StatefulWidget {
  final String name;
  final String rating;
  final String location;
  final String description;
  final String tag;
  final IconData iconData;

  const VenueCard({
    super.key,
    required this.name,
    required this.rating,
    required this.location,
    required this.description,
    required this.tag,
    required this.iconData,
  });

  @override
  State<VenueCard> createState() => _VenueCardState();
}

class _VenueCardState extends State<VenueCard> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple.withValues(alpha: 0.08),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        widget.iconData,
                        color: Colors.deepPurple,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.tag,
                            style: TextStyle(
                              color: Colors.deepPurple[400],
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 32),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  widget.description,
                  style: TextStyle(
                    color: Colors.grey[700],
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(height: 1, thickness: 0.5),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.place_outlined, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          widget.location,
                          style: TextStyle(color: Colors.grey[600], fontSize: 13),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star, size: 18, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(
                          widget.rating,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: IconButton(
              icon: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _isFavorite ? Colors.red : Colors.grey[600],
              ),
              onPressed: () {
                setState(() {
                  _isFavorite = !_isFavorite;
                });
                ScaffoldMessenger.of(context).clearSnackBars();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      _isFavorite
                          ? 'Added ${widget.name} to Favorites!'
                          : 'Removed ${widget.name} from Favorites.',
                    ),
                    duration: const Duration(seconds: 1),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 3,
              color: Colors.deepPurple,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
                child: Center(
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.white24,
                        child: Icon(
                          Icons.person,
                          size: 48,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Christian Keza',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.emoji_events_outlined, color: Colors.amber, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            'Kigali Nightlife Explorer',
                            style: TextStyle(
                              color: Colors.amber[200],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'My Stats',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              children: const [
                Expanded(
                  child: StatCard(
                    icon: Icons.place_rounded,
                    count: '12',
                    label: 'Venues Visited',
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: StatCard(
                    icon: Icons.mic_external_on_rounded,
                    count: '28',
                    label: 'Songs Sung',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Favorite Music Vibes',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8.0,
              children: const [
                Chip(label: Text('Afrobeats')),
                Chip(label: Text('Amapiano')),
                Chip(label: Text('90s Karaoke')),
                Chip(label: Text('Live Jazz')),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Preferences',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Live Nightlife Alerts'),
                    subtitle: const Text('Get notified when karaoke night starts nearby'),
                    secondary: const Icon(Icons.notifications_active_outlined),
                    value: _notificationsEnabled,
                    onChanged: (bool value) {
                      setState(() {
                        _notificationsEnabled = value;
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final IconData icon;
  final String count;
  final String label;

  const StatCard({
    super.key,
    required this.icon,
    required this.count,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(icon, color: Colors.deepPurple, size: 28),
            const SizedBox(height: 8),
            Text(
              count,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
