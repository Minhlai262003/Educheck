import 'package:educheck_web/src/presentation/module/admin/base_widget/title_page_widget.dart';
import 'package:flutter/material.dart';

class MainPageWidget extends StatelessWidget {
  MainPageWidget({super.key});

  final List<Map<String, String>> data = [
    {'title': 'Số lượng sinh viên', 'count': '300'},
    {'title': 'Số lượng môn học', 'count': '50'},
    {'title': 'Số lượng ngành học', 'count': '10'},
    {'title': 'Số lượng giảng viên', 'count': '20'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.cyan[100],
      margin: EdgeInsets.fromLTRB(0, 15, 15, 0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          int crossAxisCount = (constraints.maxWidth / 320).floor();
          crossAxisCount = crossAxisCount < 1 ? 1 : crossAxisCount;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitlePageWidget(
                nameTitle: "Dashboard",
                sizeWidth: constraints.maxWidth,
              ),
              Expanded(
                child: Card(
                  child: Container(
                    margin: EdgeInsets.all(10),
                    child: GridView.builder(
                      itemCount: data.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 8.0,
                        mainAxisSpacing: 8.0,
                        mainAxisExtent: 150,
                      ),
                      itemBuilder: (context, index) {
                        return Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data[index]['title']!,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  data[index]['count']!,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
