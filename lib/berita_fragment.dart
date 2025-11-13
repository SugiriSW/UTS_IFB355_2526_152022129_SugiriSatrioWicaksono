import 'package:flutter/material.dart';

class News {
  final String title;
  final String description;
  final String date;
  final String category;
  final String imageUrl;

  News({
    required this.title,
    required this.description,
    required this.date,
    required this.category,
    required this.imageUrl,
  });
}

class BeritaFragment extends StatelessWidget {
  final List<News> newsList = [
    News(
      title: 'Flutter 3.0 Dirilis dengan Fitur Baru',
      description: 'Google merilis Flutter 3.0 dengan dukungan platform tambahan dan performa yang ditingkatkan...',
      date: '15 Mar 2024',
      category: 'Teknologi',
      imageUrl: '',
    ),
    News(
      title: 'Pengembangan AI Terbaru di Indonesia',
      description: 'Startup lokal berhasil mengembangkan model AI yang dapat membantu dalam bidang kesehatan...',
      date: '14 Mar 2024',
      category: 'AI',
      imageUrl: '',
    ),
    News(
      title: 'Tips Mengoptimalkan Aplikasi Flutter',
      description: 'Berbagai cara untuk meningkatkan performa aplikasi Flutter Anda...',
      date: '13 Mar 2024',
      category: 'Programming',
      imageUrl: '',
    ),
    News(
      title: 'Workshop Mobile Development di Kampus',
      description: 'Acara workshop pengembangan aplikasi mobile akan diadakan di universitas ternama...',
      date: '12 Mar 2024',
      category: 'Education',
      imageUrl: '',
    ),
    News(
      title: 'Trend UI/UX Design Tahun 2024',
      description: 'Desain antarmuka yang akan populer di tahun 2024 dan bagaimana mengimplementasikannya...',
      date: '11 Mar 2024',
      category: 'Design',
      imageUrl: '',
    ),
    News(
      title: 'Keamanan Data di Aplikasi Mobile',
      description: 'Pentingnya implementasi keamanan data dalam pengembangan aplikasi mobile...',
      date: '10 Mar 2024',
      category: 'Security',
      imageUrl: '',
    ),
  ];

  BeritaFragment({super.key});

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Teknologi':
        return Colors.blue;
      case 'AI':
        return Colors.purple;
      case 'Programming':
        return Colors.green;
      case 'Education':
        return Colors.orange;
      case 'Design':
        return Colors.pink;
      case 'Security':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: newsList.length,
        itemBuilder: (context, index) {
          final news = newsList[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // News Image Placeholder
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.article,
                      color: Colors.grey[600],
                      size: 40,
                    ),
                  ),
                  const SizedBox(width: 16),

                  // News Content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category Badge
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _getCategoryColor(news.category).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            news.category,
                            style: TextStyle(
                              color: _getCategoryColor(news.category),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Title
                        Text(
                          news.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),

                        // Description
                        Text(
                          news.description,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),

                        // Date
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_today,
                              size: 14,
                              color: Colors.grey[500],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              news.date,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[500],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}