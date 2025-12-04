import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/subject_offers_entity.dart';
import 'package:flutter/material.dart';

class HoverCardWidget extends StatefulWidget {
  final SubjectOffersEntity data;
  final VoidCallback onTap;

  const HoverCardWidget({super.key, required this.data, required this.onTap});

  @override
  State<HoverCardWidget> createState() => _HoverCardWidgetState();
}

class _HoverCardWidgetState extends State<HoverCardWidget> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    final data = widget.data;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            color: isHovered ? Colors.white : Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
            boxShadow:
                isHovered
                    ? [
                      const BoxShadow(
                        color: Colors.black26,
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ]
                    : [],
          ),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  data.subject?.name ?? "",
                  style: AppTextStyles.headerCard,
                ),
              ),
              const SizedBox(height: 20),
              _buildInfoRow("Class", data.classes?.name),
              _buildInfoRow("Semester", data.semester?.name),
              _buildInfoRow(
                "Start Date",
                DateFormatter.formatStringDateTimeVN(data.startDate),
              ),
              _buildInfoRow(
                "End Date",
                DateFormatter.formatStringDateTimeVN(data.endDate),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, left: 12.0),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text("$label:", style: AppTextStyles.lable),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value ?? "No data available",
              style: AppTextStyles.body,
            ),
          ),
        ],
      ),
    );
  }
}
