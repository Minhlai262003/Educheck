import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/title_page_widget.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      margin: EdgeInsets.fromLTRB(0, 15, 15, 0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitlePageWidget(
                nameTitle: "Welcome to EduCheck",
                sizeWidth: constraints.maxWidth,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Hero Section with your graduation image
                      _buildHeroSection(constraints),
                      SizedBox(height: 20),
                      
                      // Features Section
                      _buildFeaturesSection(constraints),
                      SizedBox(height: 20),
                      
                      // About Section
                      _buildAboutSection(constraints),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeroSection(BoxConstraints constraints) {
    return Card(
      color: AppColors.card,
      child: Container(
        width: double.infinity,
        child: Column(
          children: [
            // Hero Image Section
            Container(
              width: double.infinity,
              height: 400,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(4)),
                image: DecorationImage(
                  image: AssetImage('images/graduation_ceremony.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(4)),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.7),
                    ],
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.all(40),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // School Name Overlay
                      Text(
                        "Trường Đại Học Khoa Học",
                        style: AppTextStyles.title.copyWith(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              offset: Offset(2, 2),
                              blurRadius: 4,
                              color: Colors.black.withOpacity(0.8),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 15),
                      
                      // School Motto
                      Container(
                        constraints: BoxConstraints(maxWidth: 600),
                        child: Text(
                          "Nơi khởi nguồn tri thức, ươm mầm tương lai",
                          style: AppTextStyles.body.copyWith(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            shadows: [
                              Shadow(
                                offset: Offset(1, 1),
                                blurRadius: 3,
                                color: Colors.black.withOpacity(0.8),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            // Content below image
            Container(
              padding: EdgeInsets.all(30),
              child: Column(
                children: [
                  Text(
                    "EduCheck Management System",
                    style: AppTextStyles.title.copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Container(
                    constraints: BoxConstraints(maxWidth: 700),
                    child: Text(
                      "Hệ thống quản lý giáo dục hiện đại, hỗ trợ việc quản lý sinh viên, giảng viên, môn học và điểm danh một cách hiệu quả và tiện lợi.",
                      style: AppTextStyles.body.copyWith(
                        fontSize: 16,
                        color: Colors.black54,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturesSection(BoxConstraints constraints) {
    // ← Use List<Map<String, dynamic>> for proper typing
    final List<Map<String, dynamic>> features = [
      {
        'title': 'Quản Lý Sinh Viên',
        'description': 'Hệ thống quản lý thông tin sinh viên toàn diện với khả năng theo dõi kết quả học tập.',
        'icon': Icons.groups,
        'color': Colors.blue[600]!,
      },
      {
        'title': 'Quản Lý Giảng Viên',
        'description': 'Công cụ hỗ trợ quản lý thông tin giảng viên và phân công giảng dạy hiệu quả.',
        'icon': Icons.person_outline,
        'color': Colors.green[600]!,
      },
      {
        'title': 'Điểm Danh Thông Minh',
        'description': 'Hệ thống điểm danh tự động giúp theo dõi tình hình học tập của sinh viên.',
        'icon': Icons.check_circle_outline,
        'color': Colors.orange[600]!,
      },
      {
        'title': 'Quản Lý Điểm Số',
        'description': 'Theo dõi và quản lý điểm số, kết quả học tập một cách chính xác và minh bạch.',
        'icon': Icons.grade,
        'color': Colors.purple[600]!,
      },
    ];

    return Card(
      color: AppColors.card,
      child: Container(
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            Text(
              "Tính Năng Nổi Bật",
              style: AppTextStyles.title.copyWith(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 30),
            ...features.map((feature) => Container(
              margin: EdgeInsets.only(bottom: 20),
              padding: EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 5,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: (feature['color'] as Color).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(35),
                    ),
                    child: Icon(
                      feature['icon'] as IconData,
                      color: feature['color'] as Color,
                      size: 35,
                    ),
                  ),
                  SizedBox(width: 25),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          feature['title'] as String, // ← Cast to String
                          style: AppTextStyles.title.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          feature['description'] as String, // ← Cast to String
                          style: AppTextStyles.body.copyWith(
                            color: Colors.black54,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutSection(BoxConstraints constraints) {
    return Card(
      color: AppColors.card,
      child: Container(
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            Text(
              "Về Chúng Tôi",
              style: AppTextStyles.title.copyWith(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 20),
            Container(
              constraints: BoxConstraints(maxWidth: 800),
              child: Text(
                "Trường Đại Học Khoa Học là một trong những cơ sở giáo dục đại học hàng đầu, cam kết mang đến chất lượng giáo dục xuất sắc và môi trường học tập hiện đại.\n\n"
                "Với đội ngũ giảng viên giàu kinh nghiệm và cơ sở vật chất hiện đại, chúng tôi không ngừng nỗ lực để đào tạo những thế hệ sinh viên tài năng, có khả năng thích ứng với sự phát triển của xã hội.\n\n"
                "EduCheck là hệ thống quản lý giáo dục được phát triển để hỗ trợ các hoạt động quản lý và giảng dạy tại trường, góp phần nâng cao chất lượng giáo dục và trải nghiệm học tập.",
                style: AppTextStyles.body.copyWith(
                  fontSize: 16,
                  color: Colors.black54,
                  height: 1.6,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 25),
            Container(
              padding: EdgeInsets.symmetric(vertical: 15, horizontal: 25),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text(
                "\"Tri thức - Đạo đức - Sáng tạo\"",
                style: AppTextStyles.body.copyWith(
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
