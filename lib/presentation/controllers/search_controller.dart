import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../domain/entities/search_result_entity.dart';
import '../../domain/use_cases/search_use_case.dart';

class InvoiceSearchController extends GetxController {
  InvoiceSearchController(this._searchUseCase);

  final SearchUseCase _searchUseCase;

  final TextEditingController queryController = TextEditingController();
  final RxString query = ''.obs;
  final RxBool isLoading = false.obs;
  final RxList<SearchResultEntity> results = <SearchResultEntity>[].obs;

  Worker? _debouncer;

  @override
  void onInit() {
    super.onInit();
    _debouncer = debounce<String>(
      query,
      (String value) => _performSearch(value),
      time: const Duration(milliseconds: 300),
    );
  }

  void onQueryChanged(String value) {
    query.value = value;
  }

  Future<void> _performSearch(String value) async {
    if (value.trim().isEmpty) {
      results.clear();
      return;
    }

    try {
      isLoading.value = true;
      results.assignAll(await _searchUseCase.search(value));
    } catch (error) {
      Get.snackbar('Error', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    _debouncer?.dispose();
    queryController.dispose();
    super.onClose();
  }
}
