import 'package:flutter/material.dart';

void main() {
  runApp(const RoadRakshakApp());
}

class RoadRakshakApp extends StatelessWidget {
  const RoadRakshakApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RoadRakshak',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      home: const MainNavigation(),
    );
  }
}

// ============================================================
// MAIN NAVIGATION
// ============================================================

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomeDashboard(),
    AlertsPage(),
    ReportsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.warning_amber_outlined),
            selectedIcon: Icon(Icons.warning_amber),
            label: 'Alerts',
          ),
          NavigationDestination(
            icon: Icon(Icons.analytics_outlined),
            selectedIcon: Icon(Icons.analytics),
            label: 'Reports',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ============================================================
// APP HEADER
// ============================================================

class AppHeader extends StatelessWidget {
  final String title;

  const AppHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      color: Colors.white,
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.shield, color: Colors.white, size: 23),
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// DASHBOARD
// ============================================================

class HomeDashboard extends StatefulWidget {
  const HomeDashboard({super.key});

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard> {
  bool monitoring = true;
  bool alertVisible = true;

  void simulateDetection() {
    setState(() {
      alertVisible = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Potential road hazard detected'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppHeader(title: 'RoadRakshak'),

            // Monitoring status
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1976D2), Color(0xFF2879CF)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.shield,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Road monitoring',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'ACTIVE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: true,
                    onChanged: null,
                    thumbColor: WidgetStatePropertyAll(Colors.white),
                    trackColor: WidgetStatePropertyAll(Colors.green),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: Text(
                'Safety Overview',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 14),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.45,
                children: const [
                  StatCard(
                    icon: Icons.warning_amber,
                    iconColor: Colors.orange,
                    value: '03',
                    label: 'Active Alerts',
                  ),
                  StatCard(
                    icon: Icons.verified,
                    iconColor: Colors.green,
                    value: '97%',
                    label: 'Accuracy',
                  ),
                  StatCard(
                    icon: Icons.alt_route,
                    iconColor: Colors.blue,
                    value: '12.4 km',
                    label: 'Monitored',
                  ),
                  StatCard(
                    icon: Icons.shield,
                    iconColor: Colors.indigo,
                    value: '24',
                    label: 'Safe Trips',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: Text(
                'Live Road Monitoring',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 190,
                decoration: BoxDecoration(
                  color: const Color(0xFFE0EAE2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Stack(
                  children: [
                    const Center(
                      child: Icon(
                        Icons.map,
                        size: 82,
                        color: Color(0xFFB4D9B9),
                      ),
                    ),
                    Positioned(
                      left: 65,
                      top: 70,
                      child: _MapMarker(icon: Icons.warning, color: Colors.red),
                    ),
                    Positioned(
                      right: 70,
                      top: 95,
                      child: _MapMarker(
                        icon: Icons.location_on,
                        color: Colors.blue,
                      ),
                    ),
                    Positioned(
                      left: 14,
                      bottom: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'LIVE LOCATION',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            if (alertVisible)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: HazardCard(
                  title: 'Potential Hazard Detected',
                  description:
                      'Possible pothole / road obstruction detected ahead.',
                  severity: 'HIGH',
                  onTap: () {
                    showAlertDetails(
                      context,
                      title: 'Pothole detected',
                      location: '0.8 km ahead',
                      confidence: '94%',
                      color: Colors.red,
                    );
                  },
                ),
              ),

            const SizedBox(height: 18),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: simulateDetection,
                  icon: const Icon(Icons.sensors),
                  label: const Text('SIMULATE ROAD HAZARD'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// STAT CARD
// ============================================================

class StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  const StatCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: iconColor, size: 25),
            const Spacer(),
            Text(
              value,
              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 3),
            Text(label, style: TextStyle(color: Colors.grey.shade600)),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// MAP MARKER
// ============================================================

class _MapMarker extends StatelessWidget {
  final IconData icon;
  final Color color;

  const _MapMarker({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: const [BoxShadow(blurRadius: 10, color: Colors.black26)],
      ),
      child: Icon(icon, color: Colors.white, size: 21),
    );
  }
}

// ============================================================
// HAZARD CARD
// ============================================================

class HazardCard extends StatelessWidget {
  final String title;
  final String description;
  final String severity;
  final VoidCallback onTap;

  const HazardCard({
    super.key,
    required this.title,
    required this.description,
    required this.severity,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        color: const Color(0xFFFFEEEE),
        elevation: 0,
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: Color(0xFFFFBABA)),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(Icons.warning_amber, color: Colors.red, size: 30),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(description),
                  ],
                ),
              ),
              Text(
                severity,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// ALERTS PAGE
// ============================================================

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const AppHeader(title: 'Live Alerts'),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Current Alerts',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                AlertListCard(
                  title: 'Pothole detected',
                  location: '0.8 km ahead',
                  confidence: '94%',
                  color: Colors.red,
                  onTap: () {
                    showAlertDetails(
                      context,
                      title: 'Pothole detected',
                      location: '0.8 km ahead',
                      confidence: '94%',
                      color: Colors.red,
                    );
                  },
                ),

                AlertListCard(
                  title: 'Road obstruction',
                  location: '1.6 km ahead',
                  confidence: '88%',
                  color: Colors.orange,
                  onTap: () {
                    showAlertDetails(
                      context,
                      title: 'Road obstruction',
                      location: '1.6 km ahead',
                      confidence: '88%',
                      color: Colors.orange,
                    );
                  },
                ),

                AlertListCard(
                  title: 'Uneven road surface',
                  location: '2.4 km ahead',
                  confidence: '76%',
                  color: Colors.amber.shade800,
                  onTap: () {
                    showAlertDetails(
                      context,
                      title: 'Uneven road surface',
                      location: '2.4 km ahead',
                      confidence: '76%',
                      color: Colors.amber.shade800,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// ALERT LIST CARD
// ============================================================

class AlertListCard extends StatelessWidget {
  final String title;
  final String location;
  final String confidence;
  final Color color;
  final VoidCallback onTap;

  const AlertListCard({
    super.key,
    required this.title,
    required this.location,
    required this.confidence,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.12),
          child: Icon(Icons.warning_amber, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('$location • Confidence $confidence'),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

// ============================================================
// ALERT DETAILS DIALOG
// ============================================================

void showAlertDetails(
  BuildContext context, {
  required String title,
  required String location,
  required String confidence,
  required Color color,
}) {
  showDialog(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: color),
            const SizedBox(width: 10),
            Expanded(child: Text(title)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Location',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 3),
            Text(location),

            const SizedBox(height: 14),

            const Text(
              'Detection confidence',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 3),
            Text(confidence),

            const SizedBox(height: 14),

            const Text('Status', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 3),
            const Text('Active'),

            const SizedBox(height: 14),

            const Text(
              'Description',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 3),
            const Text(
              'This hazard has been detected and requires driver attention.',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
            },
            child: const Text('CLOSE'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Alert acknowledged'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('ACKNOWLEDGE'),
          ),
        ],
      );
    },
  );
}

// ============================================================
// REPORTS PAGE
// ============================================================

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const AppHeader(title: 'Reports'),

          const SizedBox(height: 18),

          const Text(
            'Safety Report',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 16),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Icon(Icons.analytics, size: 50, color: Colors.blue),
                  const SizedBox(height: 12),
                  const Text(
                    'Weekly Safety Summary',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),

                  _ReportRow(label: 'Total distance', value: '84.6 km'),
                  _ReportRow(label: 'Hazards detected', value: '18'),
                  _ReportRow(label: 'Alerts acknowledged', value: '15'),
                  _ReportRow(label: 'Safe trips', value: '24'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          Card(
            child: ListTile(
              leading: const Icon(Icons.download, color: Colors.blue),
              title: const Text('Export Safety Report'),
              subtitle: const Text('Generate a report for your recent trips'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Report generation started')),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ReportRow extends StatelessWidget {
  final String label;
  final String value;

  const _ReportRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// ============================================================
// PROFILE PAGE
// ============================================================

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        children: [
          const AppHeader(title: 'Profile'),

          const SizedBox(height: 24),

          const Center(
            child: CircleAvatar(
              radius: 42,
              backgroundColor: Colors.blue,
              child: Icon(Icons.person, color: Colors.white, size: 45),
            ),
          ),

          const SizedBox(height: 12),

          const Center(
            child: Text(
              'Road Safety User',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 24),

          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.notifications),
                  title: const Text('Safety notifications'),
                  trailing: StatefulBuilder(
                    builder: (context, setState) {
                      bool enabled = true;

                      return Switch(
                        value: enabled,
                        onChanged: (value) {
                          setState(() {
                            enabled = value;
                          });
                        },
                      );
                    },
                  ),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(Icons.security),
                  title: Text('Privacy & Security'),
                  trailing: Icon(Icons.chevron_right),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text('About RoadRakshak'),
                  trailing: Icon(Icons.chevron_right),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
