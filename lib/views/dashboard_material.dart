import 'package:flutter/material.dart';
import '../services/service_manager.dart';
import '../widgets/custom_button.dart';

class DashboardMaterial extends StatelessWidget {
  final ServiceManager serviceManager;

  const DashboardMaterial({super.key, required this.serviceManager});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      drawer: Drawer(
        child: ListView(
          children: const [
            DrawerHeader(
              child: CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(
                  "https://cdn-icons-png.flaticon.com/512/616/616408.png",
                ),
              ),
            ),
            ListTile(title: Text("Home")),
            ListTile(title: Text("Services")),
            ListTile(title: Text("Profile")),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Stack with background image, pet overlay image, and Book Now button
            SizedBox(
              height: 220,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(
                            "https://images.unsplash.com/photo-1546182990-dffeafbe841d?w=1200&q=80&auto=format&fit=crop"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    color: Colors.black.withOpacity(0.25),
                  ),
                  const Positioned(
                    left: 16,
                    top: 16,
                    child: Text(
                      "Joshua Pet Care Services",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Positioned(
                    left: 16,
                    bottom: 16,
                    child: CircleAvatar(
                      radius: 36,
                      backgroundImage: NetworkImage(
                          "https://cdn-icons-png.flaticon.com/512/616/616408.png"),
                    ),
                  ),
                  Positioned(
                    right: 16,
                    bottom: 16,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.calendar_today),
                      label: const Text("Book Now"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Love, Care, Trust row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  Text("Love", style: TextStyle(fontWeight: FontWeight.w600)),
                  Text("Care", style: TextStyle(fontWeight: FontWeight.w600)),
                  Text("Trust", style: TextStyle(fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                "Our Services",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 6),
            ListView.builder(
              itemCount: serviceManager.getAllServices().length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final service = serviceManager.getAllServices()[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.network(
                          "https://cdn-icons-png.flaticon.com/512/616/616408.png",
                          width: 50,
                          height: 50,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(service.name,
                                  style: const TextStyle(
                                      fontSize: 16, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 4),
                              Text(service.description),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomButton(label: "View Details", onPressed: () {}),
                            const SizedBox(height: 8),
                            CustomButton(label: "Book Now", onPressed: () {}),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
