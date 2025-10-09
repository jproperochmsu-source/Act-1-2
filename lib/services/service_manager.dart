import '../models/service.dart';

class ServiceManager {
  final List<Service> services = [
    Service(
        name: "Pet Sitting",
        description:
            "Trusted at-home care for your pets while you're away. Daily feeding, playtime, and updates."),
    Service(
        name: "Dog Walking",
        description:
            "Regular walks tailored to your dog's energy level and routine."),
    Service(
        name: "Grooming",
        description:
            "Bath, brush, nail trim, and coat care to keep your pet looking great."),
    Service(
        name: "Training",
        description:
            "Positive reinforcement training for obedience and good manners."),
    Service(
        name: "Boarding",
        description:
            "Safe and comfortable overnight stays with attentive care."),
    Service(
        name: "Daycare",
        description:
            "Fun, supervised daytime socialization and enrichment activities."),
  ];

  List<Service> getAllServices() => services;
}
