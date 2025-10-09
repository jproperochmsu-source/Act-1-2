import 'package:flutter/material.dart';

class ResearchExamples extends StatelessWidget {
  const ResearchExamples({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Second Research (Pet Care Service)")),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // 1. Row & Column vs Flexbox
          const Text("1. Row & Column vs Flexbox (Web)",
              style: TextStyle(fontWeight: FontWeight.bold)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Icon(Icons.pets, size: 40, color: Colors.teal),
              Text("Grooming"),
              Icon(Icons.local_hospital, size: 40, color: Colors.orange),
              Text("Vet Check"),
            ],
          ),
          const Divider(),

          // 2. mainAxis vs crossAxis
          const Text("2. mainAxis vs crossAxis",
              style: TextStyle(fontWeight: FontWeight.bold)),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: const [
              Text("Pet Walking"),
              Text("Pet Training"),
              Text("Adoption"),
            ],
          ),
          const Divider(),

          // 3. Container
          const Text("3. Container Enhances Layout",
              style: TextStyle(fontWeight: FontWeight.bold)),
          Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.teal.shade100,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text("Special Offer: 50% Off Grooming"),
          ),
          const Divider(),

          // 4. Flex
          const Text("4. Flex Property in Responsive Design",
              style: TextStyle(fontWeight: FontWeight.bold)),
          Row(
            children: const [
              Expanded(
                  flex: 2,
                  child: ColoredBox(
                      color: Colors.teal,
                      child: Center(
                          child: Text("Pet Grooming",
                              style: TextStyle(color: Colors.white))))),
              Expanded(
                  flex: 1,
                  child: ColoredBox(
                      color: Colors.orange,
                      child: Center(
                          child: Text("Adoption",
                              style: TextStyle(color: Colors.white))))),
            ],
          ),
          const Divider(),

          // 5. Expanded vs Flexible
          const Text("5. Expanded vs Flexible",
              style: TextStyle(fontWeight: FontWeight.bold)),
          Row(
            children: const [
              Expanded(
                  child: ColoredBox(
                      color: Colors.blue,
                      child: Center(
                          child: Text("Vet Service",
                              style: TextStyle(color: Colors.white))))),
              Flexible(
                  child: ColoredBox(
                      color: Colors.red,
                      child: SizedBox(
                          width: 100,
                          height: 40,
                          child: Center(
                              child: Text("Walking",
                                  style: TextStyle(color: Colors.white)))))),
            ],
          ),
          const Divider(),

          // 6. Limitations of Row/Column
          const Text("6. Limitations of Row/Column",
              style: TextStyle(fontWeight: FontWeight.bold)),
          const Text(
              "👉 Pet service cards cannot overlap with Row/Column. Use Stack if you want badges/overlays."),
          const Divider(),

          // 7. Responsive layout with LayoutBuilder
          const Text("7. Responsive Layout (like Flexbox)",
              style: TextStyle(fontWeight: FontWeight.bold)),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 600) {
                return Row(
                  children: const [
                    Expanded(child: Text("Wide Screen: Grooming List")),
                    Expanded(child: Text("Wide Screen: Service Details")),
                  ],
                );
              } else {
                return Column(
                  children: const [
                    Text("Small Screen: Grooming List"),
                    Text("Details below"),
                  ],
                );
              }
            },
          ),
          const Divider(),

          // 8. Stack vs Row/Column
          const Text("8. Stack instead of Row/Column",
              style: TextStyle(fontWeight: FontWeight.bold)),
          Stack(
            alignment: Alignment.center,
            children: [
              Container(width: 120, height: 120, color: Colors.teal),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.pets, size: 40, color: Colors.white),
                  Text("Pet Care", style: TextStyle(color: Colors.white)),
                ],
              ),
              const Positioned(
                top: 5,
                right: 5,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.red,
                  child: Text("New",
                      style: TextStyle(fontSize: 10, color: Colors.white)),
                ),
              ),
            ],
          ),
          const Divider(),

          // 9. Padding, Margin, Alignment
          const Text("9. Padding, Margin, Alignment",
              style: TextStyle(fontWeight: FontWeight.bold)),
          Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(20),
            alignment: Alignment.centerRight,
            color: Colors.yellow.shade200,
            child: const Text("Pet Info: Regular Check-ups are important!"),
          ),
          const Divider(),

          // 10. Best Practices
          const Text("10. Best Practices for Styling & Layout",
              style: TextStyle(fontWeight: FontWeight.bold)),
          const Text("- Reuse widgets like Pet Service Cards\n"
              "- Organize code into folders (models, views, widgets, services)\n"
              "- Apply consistent theming for all Pet Care screens\n"
              "- Use const constructors when possible\n"
              "- Split long widget trees into smaller widgets"),
        ],
      ),
    );
  }
}
