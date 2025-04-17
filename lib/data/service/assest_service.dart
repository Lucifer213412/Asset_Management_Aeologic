import 'package:assest_managment/domain/model/asset/asset_model.dart';

class AssetService {
  static final List<AssetModel> _dummyAssets = [
    AssetModel(
      id: 1,
      name: 'Laptop',
      uniqueId: 'ASSET001',
      brand: 'Dell',
      model: 'XPS 13',
      serialNumber: 'SN123456',
      status: 'Active',
      description: 'Office laptop',
      branch: 'Branch A1',
      department: 'Dept A1',
    ),
    AssetModel(
      id: 2,
      name: 'Projector',
      uniqueId: 'ASSET002',
      brand: 'Epson',
      model: 'EB-S41',
      serialNumber: 'SN654321',
      status: 'In Use',
      description: 'Conference room projector',
      branch: 'Branch B1',
      department: 'Dept B1',
    ),
  ];

  /// Simulates an API call to fetch assets.
  /// Returns a copy of the dummy assets list after a delay.
  static Future<List<AssetModel>> fetchAssets() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List<AssetModel>.from(_dummyAssets);
  }

  /// Simulates an API call to add a new asset.
  /// The asset is added to the dummy asset list after a short delay.
  static Future<void> addAsset(AssetModel asset) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _dummyAssets.add(asset);
  }

  static Future<void> deleteAsset(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _dummyAssets.removeWhere((asset) => asset.id == id);
  }

  static Future<void> updateAsset(AssetModel updatedAsset) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final index = _dummyAssets.indexWhere((a) => a.id == updatedAsset.id);
    if (index != -1) _dummyAssets[index] = updatedAsset;
  }

}
