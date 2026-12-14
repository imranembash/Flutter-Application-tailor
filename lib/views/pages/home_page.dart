import 'package:flutter/material.dart';
import 'package:flutter_application_2/data/constants.dart';
import 'package:flutter_application_2/data/notifier.dart';
import 'package:flutter_application_2/views/pages/chat_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkModeNotifier,
      builder: (context, isDarkMode, child) {
        final textColor = isDarkMode ? Colors.white : Colors.black;
        final surfaceColor = isDarkMode
            ? KColors.darkSurface
            : Colors.grey[100];

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Section
                _buildWelcomeSection(context, textColor),
                SizedBox(height: 32),

                // Quick Action Buttons
                Text(
                  'Quick Actions',
                  style: KTextStyle.largeTitleText.copyWith(
                    color: isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
                SizedBox(height: 16),
                _buildQuickActions(
                  context,
                  isDarkMode,
                  surfaceColor!,
                  textColor,
                ),
                SizedBox(height: 32),

                // Featured Section
                Text(
                  'Get Started',
                  style: KTextStyle.largeTitleText.copyWith(
                    color: isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
                SizedBox(height: 16),
                _buildFeaturedCards(
                  context,
                  isDarkMode,
                  surfaceColor,
                  textColor,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildWelcomeSection(BuildContext context, Color textColor) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.teal[400]!, Colors.teal[700]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome to Your Tailor',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Get personalized style recommendations and measurements',
            style: TextStyle(fontSize: 14, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(
    BuildContext context,
    bool isDarkMode,
    Color surfaceColor,
    Color textColor,
  ) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _buildActionCard(
          context,
          icon: Icons.chat_bubble_outline,
          title: 'Chat with Tailor',
          subtitle: 'Get instant advice',
          isDarkMode: isDarkMode,
          surfaceColor: surfaceColor,
          textColor: textColor,
          onTap: () {
            _navigateToChat(context);
          },
        ),
        _buildActionCard(
          context,
          icon: Icons.straighten,
          title: 'Measurements',
          subtitle: 'Your body metrics',
          isDarkMode: isDarkMode,
          surfaceColor: surfaceColor,
          textColor: textColor,
          onTap: () {
            selectedPageNotifier.value = 1;
          },
        ),
        _buildActionCard(
          context,
          icon: Icons.palette,
          title: 'Style Selection',
          subtitle: 'Choose your style',
          isDarkMode: isDarkMode,
          surfaceColor: surfaceColor,
          textColor: textColor,
          onTap: () {
            selectedPageNotifier.value = 2;
          },
        ),
        _buildActionCard(
          context,
          icon: Icons.history,
          title: 'Recent Chats',
          subtitle: 'Your conversations',
          isDarkMode: isDarkMode,
          surfaceColor: surfaceColor,
          textColor: textColor,
          onTap: () {
            _navigateToChat(context);
          },
        ),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isDarkMode,
    required Color surfaceColor,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDarkMode ? Colors.grey[800]! : Colors.grey[300]!,
            width: 1,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.teal),
              SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              SizedBox(height: 4),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturedCards(
    BuildContext context,
    bool isDarkMode,
    Color surfaceColor,
    Color textColor,
  ) {
    return Column(
      children: [
        _buildFeatureCard(
          context,
          isDarkMode: isDarkMode,
          surfaceColor: surfaceColor,
          textColor: textColor,
          title: 'Perfect Fit Guide',
          description: 'Learn how to get measurements right',
          icon: Icons.info_outline,
        ),
        SizedBox(height: 12),
        _buildFeatureCard(
          context,
          isDarkMode: isDarkMode,
          surfaceColor: surfaceColor,
          textColor: textColor,
          title: 'Nigerian Cloth Designs',
          description: 'Explore traditional cloth designs and styles',
          icon: Icons.lightbulb_outline,
        ),
      ],
    );
  }

  Widget _buildFeatureCard(
    BuildContext context, {
    required bool isDarkMode,
    required Color surfaceColor,
    required Color textColor,
    required String title,
    required String description,
    required IconData icon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDarkMode ? Colors.grey[800]! : Colors.grey[300]!,
          width: 1,
        ),
      ),
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.teal, size: 24),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 16, color: Colors.teal),
        ],
      ),
    );
  }

  void _navigateToChat(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => _ChatPageImport()),
    );
  }
}

// Import chat page

class _ChatPageImport extends ChatPage {
  const _ChatPageImport() : super();
}
