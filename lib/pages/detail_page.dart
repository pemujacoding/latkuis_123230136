import 'package:flutter/material.dart';
import 'package:latkuis_123230136/models/animal_model.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.model});
  final Animal model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Animal Detail"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 5),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  model.image,
                  height: 500,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 10),

              /// Name
              Text(
                model.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              /// Type
              Text(
                model.type,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 10),

              /// Weight & Height
              Text("Weight: ${model.weight} kg"),
              Text("Height: ${model.height} cm"),

              const SizedBox(height: 10),

              /// Habitat
              const Text(
                "Habitat",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Wrap(
                spacing: 8,
                children: model.habitat.map((h) {
                  return Chip(label: Text(h));
                }).toList(),
              ),

              const SizedBox(height: 10),

              /// Activities
              const Text(
                "Activities",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Wrap(
                spacing: 8,
                children: model.activities.map((a) {
                  return Chip(label: Text(a));
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
