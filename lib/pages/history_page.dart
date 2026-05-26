import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../state/app_state.dart';
import '../models/calculation_record.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  void _showNoteDialog(BuildContext context, CalculationRecord record) {
    final controller = TextEditingController(text: record.note);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Add Note', style: TextStyle(color: AppColors.primaryText)),
        content: TextField(
          controller: controller,
          style: const TextStyle(color: AppColors.primaryText),
          decoration: const InputDecoration(
            hintText: 'E.g., Grocery calculation',
            hintStyle: TextStyle(color: AppColors.secondaryText),
            enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.secondaryText)),
            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.aquaAccent)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: AppColors.secondaryText)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.aquaAccent),
            onPressed: () {
              if (record.id != null) {
                AppState.instance.updateNote(record.id!, controller.text);
              }
              Navigator.pop(context);
            },
            child: const Text('Save', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'History',
                style: TextStyle(
                  color: AppColors.primaryText,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete_sweep, color: AppColors.warning),
                tooltip: 'Clear All History',
                onPressed: () {
                  AppState.instance.clearAllHistory();
                },
              ),
            ],
          ),
        ),
        Expanded(
          child: ValueListenableBuilder<List<CalculationRecord>>(
            valueListenable: AppState.instance.historyNotifier,
            builder: (context, records, _) {
              if (records.isEmpty) {
                return const Center(
                  child: Text(
                    'No calculations yet',
                    style: TextStyle(color: AppColors.secondaryText, fontSize: 18),
                  ),
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: records.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final record = records[index];
                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.aquaAccent.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                record.expression,
                                style: const TextStyle(color: AppColors.secondaryText, fontSize: 16),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              _formatTime(record.createdAt),
                              style: const TextStyle(color: AppColors.aquaAccent, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '= ${record.result}',
                          style: const TextStyle(color: AppColors.primaryText, fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        if (record.note != null && record.note!.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            record.note!,
                            style: const TextStyle(color: AppColors.aquaAccent, fontSize: 14, fontStyle: FontStyle.italic),
                          ),
                        ],
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit_note, color: AppColors.secondaryText),
                              onPressed: () => _showNoteDialog(context, record),
                              tooltip: 'Add/Edit Note',
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: AppColors.warning),
                              onPressed: () {
                                if (record.id != null) {
                                  AppState.instance.deleteHistoryItem(record.id!);
                                }
                              },
                              tooltip: 'Delete',
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
