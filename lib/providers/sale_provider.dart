import 'dart:convert';
import 'package:flutter/material.dart';
import '../core/services/api_client.dart';
import '../core/constants/api_endpoints.dart';
import '../models/sale_model.dart';
import '../core/services/secure_storage.dart';

class SaleProvider extends ChangeNotifier {
  final ApiClient _api = ApiClient();
  final List<SaleModel> _items = [];

  bool _loading = false;
  int _page = 1;
  bool _hasMore = true;
  String _search = '';

  List<SaleModel> get items {
    if (_search.isEmpty) return List.unmodifiable(_items);
    final q = _search.toLowerCase();
    return _items
        .where((s) =>
            s.customerName.toLowerCase().contains(q) ||
            s.invoiceNo.toLowerCase().contains(q))
        .toList();
  }

  bool get isLoading => _loading;
  bool get hasMore => _hasMore;

  void setSearch(String v) {
    _search = v;
    notifyListeners();
  }

  Future<void> refresh() async {
    _items.clear();
    _page = 1;
    _hasMore = true;
    await fetchNext();
  }

  Future<void> fetchNext() async {
    if (_loading || !_hasMore) return;

    _setLoading(true);

    try {
      final token = await SecureStorage.token;
      final userId = await SecureStorage.userId;

      if (token == null || userId == null) {
        await _addMock();
        return;
      }

      final res = await _api.post(
        ApiEndpoints.saleList,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: {
          "BranchID": 1,
          "CompanyID": "1901b825-fe6f-418d-b5f0-7223d0040d08",
          "CreatedUserID": userId,
          "PriceRounding": 2,
          "page_no": _page,
          "items_per_page": 10,
          "type": "Sales",
          "WarehouseID": 1,
        },
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final List<dynamic> results = data['results'] ?? data['data'] ?? [];

        if (results.isEmpty) {
          _hasMore = false;
        } else {
          _items.addAll(results.map((e) => SaleModel.fromJson(e)));
          _page++;
        }
      } else {
        await _addMock();
      }
    } catch (e) {
      debugPrint("SaleProvider error: $e");
      await _addMock();
    }

    _setLoading(false);
  }

  void _setLoading(bool value) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loading = value;
      notifyListeners();
    });
  }

  Future<void> _addMock() async {
    await Future.delayed(const Duration(milliseconds: 300));
    final now = DateTime.now();
    for (int i = 0; i < 10; i++) {
      _items.add(SaleModel(
        id: 'M${_page}_$i',
        customerName: 'Mock Customer ${((_page - 1) * 10) + i + 1}',
        invoiceNo: 'INV-${1000 + ((_page - 1) * 10) + i}',
        total: 100.0 + i,
        date: now.subtract(Duration(days: i)),
      ));
    }
    _page++;
    _hasMore = _page <= 5;
  }
}
