import 'package:assest_managment/persentation/view/asset/add_assest/add_assest_view.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view_model/assest_controller/assest_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AssetListPage extends StatelessWidget {
  final controller = Get.put(AssetController());

   AssetListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Assets")),
      drawer: const AppDrawer(),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.assetList.isEmpty) {
          return const Center(child: Text("No assets found."));
        }
        return ListView.builder(
          itemCount: controller.assetList.length,
          itemBuilder: (context, index) {
            final asset = controller.assetList[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              child: ListTile(
                title: Text(asset.name),
                subtitle: Text("ID: ${asset.uniqueId} | ${asset.status}"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () {
                        controller.populateFormForEdit(asset);
                        Get.to(() => AddAssetPage(
                          isEdit: true,
                          assetId: asset.id,
                        ));
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        Get.defaultDialog(
                          title: "Delete Asset",
                          content: const Text("Are you sure you want to delete this asset?"),
                          confirm: ElevatedButton(
                            onPressed: () {
                              Get.back();
                              controller.deleteAsset(asset.id);
                            },
                            child: const Text("Yes"),
                          ),
                          cancel: TextButton(
                            onPressed: () => Get.back(),
                            child: const Text("No"),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => AddAssetPage()),
        child: const Icon(Icons.add),
      ),
    );
  }
}
