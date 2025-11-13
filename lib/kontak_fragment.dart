import 'package:flutter/material.dart';

class Contact {
  final String name;
  final String phone;
  final String imageUrl;

  Contact({required this.name, required this.phone, required this.imageUrl});
}

class KontakFragment extends StatelessWidget {
  final List<Contact> contacts = [
    Contact(name: 'Sugiri Satrio Wicaksono', phone: '+62 812-6789-1059', imageUrl: ''),
    Contact(name: 'Jane Smith', phone: '+62 813-4567-8901', imageUrl: ''),
    Contact(name: 'Bob Johnson', phone: '+62 814-5678-9012', imageUrl: ''),
    Contact(name: 'Alice Brown', phone: '+62 815-6789-0123', imageUrl: ''),
    Contact(name: 'Charlie Wilson', phone: '+62 816-7890-1234', imageUrl: ''),
    Contact(name: 'Diana Lee', phone: '+62 817-8901-2345', imageUrl: ''),
    Contact(name: 'Edward Davis', phone: '+62 818-9012-3456', imageUrl: ''),
    Contact(name: 'Fiona Garcia', phone: '+62 819-0123-4567', imageUrl: ''),
    Contact(name: 'George Martinez', phone: '+62 820-1234-5678', imageUrl: ''),
    Contact(name: 'Helen Anderson', phone: '+62 821-2345-6789', imageUrl: ''),
    Contact(name: 'Ivan Taylor', phone: '+62 822-3456-7890', imageUrl: ''),
    Contact(name: 'Julia Thomas', phone: '+62 823-4567-8901', imageUrl: ''),
    Contact(name: 'Kevin Moore', phone: '+62 824-5678-9012', imageUrl: ''),
    Contact(name: 'Lisa Jackson', phone: '+62 825-6789-0123', imageUrl: ''),
    Contact(name: 'Mike White', phone: '+62 826-7890-1234', imageUrl: ''),
  ];

  KontakFragment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            elevation: 2,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: _getRandomColor(index),
                radius: 25,
                child: Text(
                  contact.name[0],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              title: Text(
                contact.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(contact.phone),
              trailing: Icon(
                Icons.phone,
                color: Colors.blue[800],
              ),
              onTap: () {
                // Aksi ketika kontak dipilih
              },
            ),
          );
        },
      ),
    );
  }

  Color _getRandomColor(int index) {
    final colors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.red,
      Colors.teal,
      Colors.pink,
      Colors.indigo,
    ];
    return colors[index % colors.length];
  }
}