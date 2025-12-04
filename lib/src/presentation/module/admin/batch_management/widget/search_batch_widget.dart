import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/presentation/module/admin/batch_management/batch_management_bloc.dart';
import 'package:flutter/material.dart';

class SearchBatchWidget extends StatelessWidget {
  final BatchManagementBloc bloc;
  SearchBatchWidget({super.key, required this.bloc});

  final TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width * 0.5,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Expanded(
              child: StreamBuilder<String?>(
                stream: bloc.keyWordBatchStream,
                builder: (context, snapshot) {
                  if (snapshot.hasData) searchController.text = snapshot.data!;
                  return TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: 'Enter batch name...',
                      label: Text('Search Batch', style: AppTextStyles.caption),
                      prefixIcon: const Icon(Icons.search),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              height: 48,
              child: ElevatedButton.icon(
                onPressed: () {
                  bloc.updateKeywordBatch(searchController.text.trim());
                  bloc.updateKeyWordBatchStream(searchController.text.trim());
                },
                icon: const Icon(Icons.search, color: Colors.white),
                label: const Text("Search", style: AppTextStyles.button),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
