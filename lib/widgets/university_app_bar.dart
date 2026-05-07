import 'package:flutter/material.dart';

class UniversityHeader extends StatelessWidget {
  final bool isCompact;
  final int selectedTabIndex;
  final VoidCallback onBack;
  final VoidCallback onLogoClick;

  const UniversityHeader({
    super.key,
    required this.isCompact,
    required this.selectedTabIndex,
    required this.onBack,
    required this.onLogoClick,
  });

  @override
  Widget build(BuildContext context) {
    return isCompact ? _buildCompactHeader(context) : _buildLargeHeader(context);
  }

  Widget _buildLargeHeader(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 220, // Adjusted height to match image better
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: NetworkImage('https://tse3.mm.bing.net/th/id/OIP.6CrbiQxSZ0OATLxC4LA9iAHaE1?o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: 40,
          right: 16,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_forward, color: Colors.white, size: 24),
              onPressed: onBack,
            ),
          ),
        ),
        Positioned(
          bottom: -45,
          right: 16,
          child: _buildUniversityLogo(),
        ),
      ],
    );
  }
  Widget _buildCompactHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 8),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              icon: const Icon(Icons.arrow_forward, color: Color(0xFF004D40)),
              onPressed: onLogoClick,
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'جامعة القاهرة',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF004D40),
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        const Text('مدينة الجيزة', style: TextStyle(color: Colors.grey, fontSize: 13)),
                        const SizedBox(width: 12),
                        Container(
                          width: 1,
                          height: 12,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(width: 12),
                        const Text('جامعة حكومية', style: TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ],
                ),
              ),
              _buildUniversityLogo(size: 70),
            ],
          ),
        ],
      ),
    );
  }
  Widget _buildUniversityLogo({double size = 110}) { // Increased size to match image scale
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24), // Highly rounded corners
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.network(
          'https://ksalogo.com/wp-content/uploads/2025/06/Cairo-University.png',
          height: size,
          width: size,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
