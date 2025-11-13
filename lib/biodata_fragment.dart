import 'package:flutter/material.dart';

class BiodataFragment extends StatefulWidget {
  const BiodataFragment({super.key});

  @override
  _BiodataFragmentState createState() => _BiodataFragmentState();
}

class _BiodataFragmentState extends State<BiodataFragment> {
  // Data profil statis
  final Map<String, dynamic> _profileData = {
    'nama': 'Sugiri Satrio Wicaksono',
    'nim': '15-2022-129',
    'email': 'sugirisatriow9@gmail.com',
    'jenisKelamin': 'Laki-laki',
    'pendidikan': 'S1 Informatika',
    'tanggalLahir': '08 Agustus 2005',
    'umur': '20 Tahun',
    'tempatLahir': 'Gresik',
    'alamat': 'Jl. Sansiviera Utara No 3, Bandung',
    'noTelepon': '+62 812-3456-7890',
    'hobi': 'Programming, Gaming, Reading',
    'jurusan': 'Teknik Informatika',
    'universitas': 'ITENAS',
    'semester': '7',
  };

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Profile Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.blue[800]!, Colors.purple[700]!],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                    image: const DecorationImage(
                      image: AssetImage('assets/images/profile.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  _profileData['nama']!,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 5),
                const Text(
                  'Flutter Developer',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'NIM: ${_profileData['nim']}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Informasi Pribadi
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.person, color: Colors.blue[800], size: 24),
                      const SizedBox(width: 10),
                      Text(
                        'Informasi Pribadi',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[800],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildInfoRow('Nama Lengkap', _profileData['nama']!),
                  _buildInfoRow('NIM', _profileData['nim']!),
                  _buildInfoRow('Email', _profileData['email']!),
                  _buildInfoRow('Jenis Kelamin', _profileData['jenisKelamin']!),
                  _buildInfoRow('Tempat Lahir', _profileData['tempatLahir']!),
                  _buildInfoRow('Tanggal Lahir', _profileData['tanggalLahir']!),
                  _buildInfoRow('Umur', _profileData['umur']!),
                  _buildInfoRow('No. Telepon', _profileData['noTelepon']!),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Informasi Pendidikan
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.school, color: Colors.blue[800], size: 24),
                      const SizedBox(width: 10),
                      Text(
                        'Informasi Pendidikan',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[800],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildInfoRow('Universitas', _profileData['universitas']!),
                  _buildInfoRow('Jurusan', _profileData['jurusan']!),
                  _buildInfoRow('Semester', _profileData['semester']!),
                  _buildInfoRow('Pendidikan', _profileData['pendidikan']!),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Informasi Lainnya
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.favorite, color: Colors.blue[800], size: 24),
                      const SizedBox(width: 10),
                      Text(
                        'Informasi Lainnya',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[800],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildInfoRow('Alamat', _profileData['alamat']!),
                  _buildInfoRow('Hobi', _profileData['hobi']!),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Tombol Edit Profile (opsional)
          Container(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Fitur edit profile akan datang!'),
                    backgroundColor: Colors.blue,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[800], // Background tombol
                foregroundColor: Colors.white, // Ini yang bikin tulisan dan icon jadi putih
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.edit, size: 20), // Icon akan jadi putih
                  SizedBox(width: 10),
                  Text(
                    'Edit Profile', // Text akan jadi putih
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            ':',
            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}