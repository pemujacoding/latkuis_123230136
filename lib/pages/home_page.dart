import 'package:flutter/material.dart';
import 'package:latkuis_123230136/models/animal_model.dart';
import 'package:latkuis_123230136/models/animals_data.dart';
import 'package:latkuis_123230136/pages/detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Animal List"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
          child: Center(
        child: GridView.builder(
            itemCount: dummyAnimals.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.75,
            ),
            itemBuilder: (context, index) {
              return Ink(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              DetailPage(model: dummyAnimals[index]),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          )
                        ],
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: Image.network(
                              dummyAnimals[index].image,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            dummyAnimals[index].name,
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            dummyAnimals[index].type,
                            style: const TextStyle(color: Colors.grey),
                          ),
                          Wrap(
                              spacing: 4,
                              children: dummyAnimals[index].habitat.map((h) {
                                return Chip(
                                  label: Text(
                                    h,
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                );
                              }).toList())
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
      )),
    );
  }
}
