import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../services/service_manager.dart';
import '../widgets/custom_button.dart';

class DashboardCupertino extends StatelessWidget {
  final ServiceManager serviceManager;

  const DashboardCupertino({super.key, required this.serviceManager});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text("About Us"),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // About Us section in a Container with padding, margin, background color
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: CupertinoColors.systemGrey5,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "About Us - Joshua's Pet Care Services\n\n"
                  "At Joshua's Pet Care Services, we are passionate about providing exceptional care and companionship for your beloved pets. Founded by animal lovers, our mission is to ensure that every pet feels safe, loved, and happy while in our care.",
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 12),
              const Text("Customer Feedback", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              // 4 chat bubbles conversation
              _chatBubble(left: true, text: "Hi! Welcome to Joshua's Pet Care Services. How can we help?"),
              _chatBubble(left: false, text: "I'd like to know more about your daycare."),
              _chatBubble(left: true, text: "Our daycare offers safe play, socialization, and regular updates."),
              _chatBubble(left: false, text: "Sounds perfect! How do I book?"),
              const SizedBox(height: 16),
              const Text("Grid-like Layout (Row + Column)", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              // Grid-like using Row + Column (no GridView)
              Column(
                children: [
                  Row(
                    children: const [
                      Expanded(child: _GridTile(color: Colors.teal, label: "Care")),
                      Expanded(child: _GridTile(color: Colors.orange, label: "Love")),
                    ],
                  ),
                  Row(
                    children: const [
                      Expanded(child: _GridTile(color: Colors.blue, label: "Trust")),
                      Expanded(child: _GridTile(color: Colors.purple, label: "Joy")),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GridTile extends StatelessWidget {
  final Color color;
  final String label;

  const _GridTile({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      margin: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}

Widget _chatBubble({required bool left, required String text}) {
  final Color bg = left ? Colors.blue.shade100 : Colors.green.shade100;
  final Alignment align = left ? Alignment.centerLeft : Alignment.centerRight;
  final EdgeInsets margin = left
      ? const EdgeInsets.only(right: 60, top: 6, bottom: 6)
      : const EdgeInsets.only(left: 60, top: 6, bottom: 6);
  return Align(
    alignment: align,
    child: Container(
      margin: margin,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text),
    ),
  );
}
