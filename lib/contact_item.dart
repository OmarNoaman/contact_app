import 'package:flutter/material.dart';
import 'contact_model.dart';

class ContactItem extends StatelessWidget {
  final ContactModel contact;
  final VoidCallback onDelete;

  const ContactItem({super.key, required this.contact, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1D4),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
              child: Image.asset(
                'assets/person.jpg',
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.person, size: 60, color: Color(0xFF29384D)),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(
                  contact.name,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(contact.email, maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(contact.phone),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: onDelete,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF93E3E),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
              ),
              minimumSize: const Size(double.infinity, 40),
            ),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
        ],
      ),
    );
  }
}