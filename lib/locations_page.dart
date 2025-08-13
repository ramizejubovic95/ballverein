import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pauliverein/controller/demo_controller.dart';
import 'package:pauliverein/location_details_page.dart';

class LocationsPage extends StatelessWidget {
  const LocationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    DemoController controller = Get.find();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Obx(
          () => ListView.separated(
            itemBuilder: (context, index) => Card(
              color: Colors.white,
              child: InkWell(
                onTap: () => Get.to(
                  () => LocationDetailsPage(
                    location: controller.locations[index],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    spacing: 1,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(controller.locations[index].name),
                      Text(controller.locations[index].address),
                    ],
                  ),
                ),
              ),
            ),
            separatorBuilder: (context, index) => SizedBox(height: 10),
            itemCount: controller.locations.length,
          ),
        ),
      ),
    );
  }
}

class Location {
  final String id;
  final String name;
  final String address;
  final List<Person> persons;
  final bool isClosed;

  Location({
    required this.id,
    required this.name,
    required this.address,
    this.persons = const [],
    this.isClosed = false,
  });
}

class Person {
  final String id;
  final String name;
  final bool isChecked;

  Person({required this.id, required this.name, this.isChecked = false});
}
