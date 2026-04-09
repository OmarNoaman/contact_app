import 'package:flutter/material.dart';
import 'contact_model.dart';
import 'contact_item.dart';
import 'add_contact_bottom_sheet.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<ContactModel> contacts = [];
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  void addNewContact() {
    if (nameController.text.isNotEmpty) {
      setState(() {
        contacts.add(ContactModel(
          name: nameController.text,
          email: emailController.text,
          phone: phoneController.text,
        ));
      });
      nameController.clear();
      emailController.clear();
      phoneController.clear();
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Image.asset('assets/logo.png', height: 35),
      ),
      body: contacts.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/empty.png', height: 200),
            const SizedBox(height: 20),
            const Text(
              'There is No Contacts Added Here',
              style: TextStyle(color: Color(0xFFFFF1D4), fontSize: 18),
            ),
          ],
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
        ),
        itemCount: contacts.length,
        itemBuilder: (context, index) => ContactItem(
          contact: contacts[index],
          onDelete: () => setState(() => contacts.removeAt(index)),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFFF1D4),
        onPressed: () => showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) => AddContactBottomSheet(
            nameController: nameController,
            emailController: emailController,
            phoneController: phoneController,
            onAdd: addNewContact,
          ),
        ),
        child: const Icon(Icons.add, color: Color(0xFF29384D)),
      ),
    );
  }
}