import 'dart:math';

import 'package:get/get.dart';
import 'package:pauliverein/locations_page.dart';

class DemoBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(DemoController(), permanent: true);
  }
}

class DemoController extends GetxController {
  final _locations = <Location>[].obs;

  @override
  void onInit() {
    super.onInit();

    List<String> locationNames = const [
      "Hallstatt",
      "Zell am See",
      "Lienz",
      "Krems an der Donau",
      "Gmunden",
      "Sankt Johann im Pongau",
      "Eisenstadt",
      "Leoben",
      "Schladming",
      "Baden bei Wien",
    ];

    List<String> firstNames = const [
      "Lukas",
      "Finn",
      "Leon",
      "Maximilian",
      "Paul",
      "Emma",
      "Lina",
      "Mia",
      "Hannah",
      "Sophie",
    ];

    List<String> lastNames = const [
      "Müller",
      "Schmidt",
      "Schneider",
      "Fischer",
      "Weber",
      "Meyer",
      "Wagner",
      "Becker",
      "Hoffmann",
      "Schäfer",
    ];

    Random random = Random();

    for (int i = 0; i < 10; i++) {
      List<Person> persons = [];
      for (int j = 0; j < 20; j++) {
        String randomName =
            '${firstNames[random.nextInt(firstNames.length)]} ${lastNames[random.nextInt(lastNames.length)]}';

        Person person = Person(id: j.toString(), name: randomName);

        persons.add(person);
      }
      Location location = Location(
        id: i.toString(),
        name: locationNames[i],
        address: "${locationNames[i]} Straße $i",
        persons: persons,
      );

      _locations.add(location);
    }
  }

  List<Location> get locations => _locations;
}
