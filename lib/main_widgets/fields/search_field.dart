import 'dart:async';
import 'package:flutter/material.dart';

typedef FilterLogic<T> = bool Function(T item, String query);

class SearchFiled<T> {
  final FilterLogic<T> filterLogic;
  final Duration debounceDuration;
  late final TextEditingController controller;
  Timer? _debounce;
  String _query = '';
  List<T> _sourceList = [];
  final ValueNotifier<List<T>> filteredListNotifier = ValueNotifier([]);
  bool get isSearching => _query.isNotEmpty;
  String get query => _query;

  SearchFiled({
    required this.filterLogic,
    this.debounceDuration = const Duration(milliseconds: 500),
  }) {
    controller = TextEditingController();
    controller.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    final newQuery = controller.text.trim();
    if (newQuery == _query) return;

    _query = newQuery;
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(debounceDuration, _applyFilter);
  }

  void updateSourceList(List<T> newSourceList) {
    _sourceList = List.from(newSourceList);
    _applyFilter();
  }

  void _applyFilter() {
    if (_query.isEmpty) {
      filteredListNotifier.value = List.from(_sourceList);
    } else {
      final lowerCaseQuery = _query.toLowerCase();
      filteredListNotifier.value = _sourceList.where((item) {
        try {
          return filterLogic(item, lowerCaseQuery);
        } catch (e) {
          print("Error during filtering item: $e");
          return false;
        }
      }).toList();
    }
  }

  void clearSearch() {
    if (_query.isEmpty) return;
    _query = '';
    controller.clear();
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _applyFilter();
  }

  void dispose() {
    _debounce?.cancel();
    controller.removeListener(_onSearchChanged);
    controller.dispose();
    filteredListNotifier.dispose();
  }
}