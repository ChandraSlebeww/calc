import 'package:flutter/foundation.dart';
import '../models/calculation_record.dart';
import '../database/database_helper.dart';

class AppState {
  static final AppState instance = AppState._init();
  AppState._init();

  final ValueNotifier<List<CalculationRecord>> historyNotifier =
      ValueNotifier<List<CalculationRecord>>([]);

  Future<void> loadHistory() async {
    final history = await DatabaseHelper.instance.readAllHistory();
    historyNotifier.value = history;
  }

  Future<void> addHistory(CalculationRecord record) async {
    final savedRecord = await DatabaseHelper.instance.create(record);
    historyNotifier.value = [savedRecord, ...historyNotifier.value];
  }

  Future<void> updateNote(int id, String note) async {
    final record = await DatabaseHelper.instance.readRecord(id);
    if (record != null) {
      final updatedRecord = record.copyWith(note: note);
      await DatabaseHelper.instance.update(updatedRecord);
      await loadHistory();
    }
  }

  Future<void> deleteHistoryItem(int id) async {
    await DatabaseHelper.instance.delete(id);
    await loadHistory();
  }

  Future<void> clearAllHistory() async {
    await DatabaseHelper.instance.clearHistory();
    historyNotifier.value = [];
  }
}
