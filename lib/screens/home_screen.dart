import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../controllers/profile_controller.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final HomeController homeCtrl = Get.put(HomeController());
  final ProfileController profileCtrl = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: _currentIndex == 0 ? _buildHomeTab() : ProfileScreen(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          if (index == 1) {
            profileCtrl.refreshData();
          }
        },
        selectedItemColor: const Color(0xFF4A6CF7),
        unselectedItemColor: const Color(0xFF8E92A4),
        backgroundColor: Colors.white,
        elevation: 8,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTab() {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Questionnaires',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E2432),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Select a questionnaire to begin',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF8E92A4),
                      ),
                    ),
                  ],
                ),
                CircleAvatar(
                  backgroundColor: const Color(0xFF4A6CF7).withValues(alpha: 0.1),
                  child: const Icon(Icons.assignment, color: Color(0xFF4A6CF7)),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: Obx(() {
              if (homeCtrl.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(color: Color(0xFF4A6CF7)),
                );
              }

              if (homeCtrl.questionnaires.isEmpty) {
                return const Center(
                  child: Text('No questionnaires available'),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: homeCtrl.questionnaires.length,
                itemBuilder: (context, index) {
                  final item = homeCtrl.questionnaires[index];
                  return _buildQuestionnaireCard(item, index);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionnaireCard(dynamic questionnaire, int index) {
    // different colors for cards
    List<Color> cardColors = [
      const Color(0xFF4A6CF7),
      const Color(0xFF7C3AED),
      const Color(0xFFEF4444),
      const Color(0xFF10B981),
    ];
    Color cardColor = cardColors[index % cardColors.length];

    return GestureDetector(
      onTap: () async {
        await Get.toNamed('/questionnaire', arguments: questionnaire);
        profileCtrl.refreshData();
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // icon container
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: cardColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.quiz_outlined,
                color: cardColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            // text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    questionnaire.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1E2432),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    questionnaire.description,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF8E92A4),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Color(0xFFCBCED8),
            ),
          ],
        ),
      ),
    );
  }
}
