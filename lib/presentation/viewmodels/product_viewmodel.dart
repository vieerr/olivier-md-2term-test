import 'package:flutter/material.dart';
import '../../data/models/product_model.dart';
import '../../data/repositories/product_repository.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductRepository repository;

  ProductViewModel({required this.repository});

  List<ProductModel> _allProducts = [];
  List<ProductModel> _displayedProducts = [];
  List<String> _categories = [];

  bool _isLoading = false;
  String? _errorMessage;
  String? _selectedCategory;

  // Pagination
  int _currentPage = 1;
  final int _itemsPerPage = 6;

  List<ProductModel> get products => _displayedProducts;
  List<String> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get selectedCategory => _selectedCategory;
  int get currentPage => _currentPage;
  int get totalPages => (_allProducts.length / _itemsPerPage).ceil();

  Future<void> loadInitialData() async {
    _setLoading(true);
    try {
      await Future.wait([_fetchProducts(), _fetchCategories()]);
      _applyFiltersAndPagination();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> _fetchProducts() async {
    _allProducts = await repository.getProducts();
  }

  Future<void> _fetchCategories() async {
    _categories = await repository.getCategories();
  }

  void filterByCategory(String? category) {
    _selectedCategory = category;
    _currentPage = 1; // Reset to first page
    _applyFiltersAndPagination();
  }

  void setPage(int page) {
    if (page < 1 || page > totalPages) return;
    _currentPage = page;
    _applyFiltersAndPagination();
  }

  void _applyFiltersAndPagination() {
    List<ProductModel> filtered = _allProducts;

    if (_selectedCategory != null) {
      filtered = _allProducts
          .where((p) => p.category == _selectedCategory)
          .toList();
    }

    // Pagination logic
    int startIndex = (_currentPage - 1) * _itemsPerPage;
    int endIndex = startIndex + _itemsPerPage;

    if (startIndex >= filtered.length) {
      _displayedProducts = [];
    } else {
      _displayedProducts = filtered.sublist(
        startIndex,
        endIndex > filtered.length ? filtered.length : endIndex,
      );
    }

    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
