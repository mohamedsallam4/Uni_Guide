import 'package:flutter/material.dart';

class AlumniTab extends StatelessWidget {
  const AlumniTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Success Stories Section
          const Row(
            children: [
              Text(
                'قصص نجاح',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF004D40),
                ),
              ),
              SizedBox(width: 8),
              Text('🌟', style: TextStyle(fontSize: 18)),
            ],
          ),
          const SizedBox(height: 16),
          _buildAlumniCard(
            name: 'د. مجدي يعقوب',
            description: 'مؤسسة مجدي يعقوب لأمراض القلب',
            batch: 'دفعة 2018',
            imageUrl: 'https://tse3.mm.bing.net/th/id/OIP.sdaFCnlYOPuQ3iwkU9vXkwHaEU?rs=1&pid=ImgDetMain&o=7&rm=3',
            badgeUrl: 'https://www.myf-egypt.org/Content/images/logo.png',
          ),
          const SizedBox(height: 12),
          _buildAlumniCard(
            name: 'نجيب محفوظ',
            description: 'الأديب الحائز على جائزة نوبل',
            batch: 'دفعة 2020',
            imageUrl: 'https://tse3.mm.bing.net/th/id/OIP.CJvQBrfwAwP-8Teu-7WjvQHaEn?rs=1&pid=ImgDetMain&o=7&rm=3',
            badgeUrl: 'https://upload.wikimedia.org/wikipedia/en/thumb/e/ed/Nobel_Prize.png/220px-Nobel_Prize.png',
          ),
          
          const SizedBox(height: 32),

          // University Life Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Text(
                    'الحياة الجامعية',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF004D40),
                    ),
                  ),
                  SizedBox(width: 8),
                  Text('📸', style: TextStyle(fontSize: 18)),
                ],
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                child: const Text(
                  'عرض الكل (45) ←',
                  style: TextStyle(color: Color(0xFFA3E671), fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildGallery(),
          const SizedBox(height: 100), // Padding for bottom bar
        ],
      ),
    );
  }
  Widget _buildAlumniCard({
    required String name,
    required String description,
    required String batch,
    required String imageUrl,
    required String badgeUrl,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Profile Photo on the right (First in RTL Row)
          Container(
            height: 60,
            width: 60,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child: Image.network(imageUrl, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 12),
          // Info in the middle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF004D40),
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    batch,
                    style: const TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Badge/Logo on the left (Last in RTL Row)
          Container(
            height: 50,
            width: 50,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 5,
                )
              ]
            ),
            child: ClipOval(
              child: Image.network(badgeUrl, fit: BoxFit.contain, errorBuilder: (c, e, s) => const Icon(Icons.star, color: Colors.orange)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGallery() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // One large vertical image on the right (First in RTL Row)
        Expanded(
          flex: 1,
          child: _buildGalleryImage('https://images.unsplash.com/photo-1523240795612-9a054b0db644?w=500', 332),
        ),
        const SizedBox(width: 12),
        // Two stacked images on the left (Second in RTL Row)
        Expanded(
          flex: 1,
          child: Column(
            children: [
              _buildGalleryImage('https://images.unsplash.com/photo-1523050853064-8521a30d0a63?w=500', 140),
              const SizedBox(height: 12),
              _buildGalleryImage('https://images.unsplash.com/photo-1541339907198-e08756ebafe3?w=500', 180),
            ],
          ),
        ),
      ],
    );
  }
  Widget _buildGalleryImage(String url, double height) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(url),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
