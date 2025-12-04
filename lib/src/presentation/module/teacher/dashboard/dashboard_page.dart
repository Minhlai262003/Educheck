import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/presentation/module/teacher/base_widget/title_page_widget.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.cyan[50], // ← Teacher background color
      margin: EdgeInsets.fromLTRB(0, 15, 15, 15), // ← Teacher margin pattern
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
      color: Colors.white, // ← Teacher card color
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
                  image: AssetImage('images/graduation_ceremony.jpg'), // ← Fixed path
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
                    "EduCheck - Teacher Portal",
                    style: AppTextStyles.title.copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[600], // ← Teacher primary color
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Container(
                    constraints: BoxConstraints(maxWidth: 700),
                    child: Text(
                      "Chào mừng quý thầy cô đến với hệ thống quản lý giáo dục EduCheck. Nơi hỗ trợ giảng viên trong việc quản lý lớp học, điểm danh và theo dõi kết quả học tập của sinh viên.",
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
    final List<Map<String, dynamic>> features = [
      {
        'title': 'Quản Lý Lịch Dạy',
        'description': 'Xem lịch dạy hàng tuần, thông tin lớp học và thời gian biểu chi tiết.',
        'icon': Icons.schedule,
        'color': Colors.blue[600]!,
      },
      {
        'title': 'Điểm Danh Sinh Viên',
        'description': 'Tạo mã QR và thực hiện điểm danh sinh viên nhanh chóng, chính xác.',
        'icon': Icons.qr_code_scanner,
        'color': Colors.green[600]!,
      },
      {
        'title': 'Quản Lý Điểm Số',
        'description': 'Nhập và cập nhật điểm số, theo dõi tiến độ học tập của từng sinh viên.',
        'icon': Icons.assessment,
        'color': Colors.orange[600]!,
      },
      {
        'title': 'Báo Cáo & Thống Kê',
        'description': 'Xem báo cáo tổng quan về tình hình học tập và điểm danh của lớp.',
        'icon': Icons.analytics,
        'color': Colors.purple[600]!,
      },
    ];

    return Card(
      color: Colors.white, // ← Teacher card color
      child: Container(
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            Text(
              "Tính Năng Dành Cho Giảng Viên",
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
                color: Colors.grey[50], // ← Light teacher background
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
                          feature['title'] as String,
                          style: AppTextStyles.title.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          feature['description'] as String,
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
      color: Colors.white, // ← Teacher card color
      child: Container(
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            Text(
              "Dành Cho Đội Ngũ Giảng Viên",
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
                "EduCheck được thiết kế đặc biệt để hỗ trợ đội ngũ giảng viên trong công tác giảng dạy và quản lý sinh viên. Hệ thống cung cấp các công cụ hiện đại giúp tối ưu hóa quy trình giảng dạy.\n\n"
                "Với giao diện thân thiện và dễ sử dụng, quý thầy cô có thể dễ dàng quản lý lịch dạy, thực hiện điểm danh, cập nhật điểm số và theo dõi tiến độ học tập của sinh viên.\n\n"
                "Chúng tôi cam kết mang đến trải nghiệm tốt nhất, giúp giảng viên tập trung vào việc truyền đạt kiến thức và phát triển tài năng của thế hệ trẻ.",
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
                color: Colors.blue[50], // ← Teacher accent color
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text(
                "\"Giáo dục là chìa khóa mở ra tương lai\"",
                style: AppTextStyles.body.copyWith(
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  color: Colors.blue[600], // ← Teacher primary color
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
