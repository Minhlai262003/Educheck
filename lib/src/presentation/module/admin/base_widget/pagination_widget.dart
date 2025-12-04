import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class PaginationWidget extends StatefulWidget {
  final int totalItems;
  final int itemsPerPage;
  final int currentPage;
  final void Function(int currentPage)? onPageChanged;
  const PaginationWidget({
    super.key,
    required this.totalItems,
    required this.itemsPerPage,
    this.onPageChanged,
    required this.currentPage,
  });

  @override
  State<PaginationWidget> createState() => _PaginationWidgetState();
}

class _PaginationWidgetState extends State<PaginationWidget> {
  late int currentPage;

  int get totalPages => (widget.totalItems / widget.itemsPerPage).ceil();

  List<String> getCurrentPageItems() {
    int start = (currentPage - 1) * widget.itemsPerPage;
    int end = (start + widget.itemsPerPage).clamp(0, widget.totalItems);
    return List.generate(
      widget.totalItems,
      (i) => "Item #${i + 1}",
    ).sublist(start, end);
  }

  @override
  void initState() {
    super.initState();
    currentPage = widget.currentPage;
  }

  @override
  void didUpdateWidget(covariant PaginationWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentPage != oldWidget.currentPage) {
      setState(() {
        currentPage = widget.currentPage;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.currentPage != currentPage) {
      setState(() {
        currentPage = widget.currentPage;
      });
    }
    return Card(
      color: AppColors.card,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed:
                  currentPage > 1
                      ? () {
                        setState(() {
                          currentPage--;
                        });
                        widget.onPageChanged?.call(currentPage);
                      }
                      : null,
              child: const Text("Previous"),
            ),
            const SizedBox(width: 16),
            Text("Page $currentPage of $totalPages"),
            const SizedBox(width: 16),
            ElevatedButton(
              onPressed:
                  currentPage < totalPages
                      ? () {
                        setState(() {
                          currentPage++;
                        });
                        widget.onPageChanged?.call(currentPage);
                      }
                      : null,
              child: const Text("Next"),
            ),
          ],
        ),
      ),
    );
  }
}
