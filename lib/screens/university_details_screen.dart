import 'package:flutter/material.dart';
import '../widgets/university_app_bar.dart';
import '../widgets/university_overview_tab.dart';
import '../widgets/university_colleges_tab.dart';
import '../widgets/university_alumni_tab.dart';

class UniversityDetailsScreen extends StatefulWidget {
  const UniversityDetailsScreen({super.key});

  @override
  State<UniversityDetailsScreen> createState() => _UniversityDetailsScreenState();
}

class _UniversityDetailsScreenState extends State<UniversityDetailsScreen> {
  int _selectedTabIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            // Header: Switches between Large and Compact with AnimatedSwitcher
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              transitionBuilder: (Widget child, Animation<double> animation) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, -0.1),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                );
              },
              child: UniversityHeader(
                key: ValueKey<bool>(_selectedTabIndex != 0),
                isCompact: _selectedTabIndex != 0,
                selectedTabIndex: _selectedTabIndex,
                onBack: () => Navigator.maybePop(context),
                onLogoClick: () => setState(() => _selectedTabIndex = 0),
              ),
            ),
            // Info Section (Tag, Name, Location) - Only for Overview Tab
            AnimatedOpacity(
              duration: const Duration(milliseconds: 400),
              opacity: _selectedTabIndex == 0 ? 1.0 : 0.0,
              child: Visibility(
                visible: _selectedTabIndex == 0,
                child: _buildOverviewInfo(),
              ),
            ),

            // Custom Tab Bar
            _buildTabBar(),
            const Divider(height: 1),

            // Tab Content with AnimatedSwitcher for smooth transition
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                switchInCurve: Curves.easeIn,
                switchOutCurve: Curves.easeOut,
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.05, 0),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: SingleChildScrollView(
                  key: ValueKey<int>(_selectedTabIndex),
                  child: _buildTabContent(),
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: _buildFAB(),
        bottomNavigationBar: _buildBottomBar(),
      ),
    );
  }

  Widget _buildOverviewInfo() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 55, 16, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start, 
            children: [
              Text(
                'جامعة القاهرة',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF004D40),
                ),
              ),
              SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.location_on_outlined, size: 20, color: Colors.grey),
                  SizedBox(width: 4),
                  Text(
                    'مدينة الجيزة',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFA3E671),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'جامعة حكومية',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildTabItem('نبذة عامة', 0),
          _buildTabItem('الكليات والمصاريف', 1),
          _buildTabItem('الخريجين', 2),
        ],
      ),
    );
  }

  Widget _buildTabItem(String title, int index) {
    bool isSelected = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTabIndex = index),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              fontSize: 16,
              color: isSelected ? const Color(0xFF004D40) : Colors.grey,
            ),
          ),
          const SizedBox(height: 6),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 3,
            width: isSelected ? 70 : 0,
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF004D40) : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTabIndex) {
      case 0:
        return const OverviewTab();
      case 1:
        return const CollegesTab();
      case 2:
        return const AlumniTab();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildFAB() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 80.0),
      child: FloatingActionButton.extended(
        onPressed: () {},
        elevation: 4,
        backgroundColor: const Color(0xFFA3E671),
        label: const Text('اسأل فهيم', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        icon: const Icon(Icons.face, color: Colors.black),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFA3E671),
                foregroundColor: Colors.black,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'قدم الآن',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 1,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.bookmark_border, color: Color(0xFF004D40)),
              label: const Text(
                'المفضلة',
                style: TextStyle(color: Color(0xFF004D40), fontWeight: FontWeight.bold),
              ),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: Color(0xFF004D40), width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
