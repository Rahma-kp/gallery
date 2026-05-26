import 'package:flutter/material.dart';
import '../models/image_model.dart';
import '../services/api_service.dart';

class GalleryProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<ImageModel> images = [];
  bool isLoading = false;
  String error = '';

  Future<void> getImages() async {
    try {
      isLoading = true;
      error = '';
      notifyListeners();

      images = await _apiService.fetchImages();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}