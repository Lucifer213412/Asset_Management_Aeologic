import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/dialog_box_widget.dart';
import 'package:assest_managment/domain/model/asset/asset_model.dart';
import 'package:assest_managment/persentation/view/asset/add_assest/add_assest_view.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view_model/assest_controller/assest_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';

class AssetView extends StatefulWidget {
  AssetView({super.key});

  @override
  State<AssetView> createState() => _AssetViewState();
}

class _AssetViewState extends State<AssetView> {
  late final AssetController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(AssetController(), permanent: true); // << ensure permanent
  }

  @override
  void dispose() {
    // If you don't use permanent: true, and want to dispose:
    // Get.delete<UserController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Assets"),
        centerTitle: true,
      ),
      drawer: const AppDrawer(),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.assetList.isEmpty) {
          return const Center(child: Text("No assets found."));
        }
        return SlidableAutoCloseBehavior(
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: controller.assetList.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, index) {
              final asset = controller.assetList[index];
              return Slidable(
                key: ValueKey(asset.id),
                endActionPane: ActionPane(
                  motion: const ScrollMotion(),
                  children: [
                    _buildSlidableAction(
                      color: Colors.blue.shade100,
                      iconColor: Colors.blue.shade800,
                      icon: Icons.edit,
                      onPressed: (_) {
                        Get.to(() => AddAssetPage(isEdit: true, asset: asset));
                      },
                    ),
                    _buildSlidableAction(
                      color: Colors.red.shade100,
                      iconColor: Colors.red,
                      icon: Icons.delete,
                      onPressed: (_) => _confirmDelete(context, asset),
                    ),
                  ],
                ),
                child: _buildAssetCard(context, asset, index),
              );
            },
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => const AddAssetPage(isEdit: false,)),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSlidableAction({required Color color, required Color iconColor, required IconData icon, required Function(BuildContext) onPressed}) {
    return SlidableAction(
      onPressed: onPressed,
      backgroundColor: color,
      foregroundColor: iconColor,
      icon: icon,
      borderRadius: BorderRadius.circular(12),
    );
  }

  Widget _buildAssetCard(BuildContext context, AssetModel asset, int index) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        leading: CircleAvatar(
          backgroundColor: Colors.blue.shade50,
          child: Text(
            '${index + 1}',
            style: TextStyle(
              color: Colors.blue.shade800,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(asset.name, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text("ID: ${asset.uniqueId}  •  ${asset.status}"),
      ),
    );
  }

  void _confirmDelete(BuildContext context, AssetModel asset) {
    DialogsBox.showDeleteSelectedDialog(
      context: context,
      name: asset.name,
      title: 'Asset',
      subtitle: '',
      onConfirm: () {
        Get.back();
        controller.deleteAsset(asset.id);
      },
      onCancel: () => Get.back(),
    );
  }
}
