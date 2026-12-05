import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:week6_api_app/features/categories/domain/entities/category.dart';
import 'package:week6_api_app/features/categories/presentation/controllers/category_controller.dart';
import 'package:week6_api_app/features/categories/presentation/widgets/category_form_dialog.dart';

class CategoriesPage extends GetView<CategoryController> {
  const CategoriesPage({super.key});

  void _openAddDialog() {
    Get.dialog(
      CategoryFormDialog(
        onSubmit: (name) => controller.addCategory(name),
      ),
    );
  }

  void _openEditDialog(Category category) {
    Get.dialog(
      CategoryFormDialog(
        category: category,
        onSubmit: (name) => controller.editCategory(id: category.id, name: name),
      ),
    );
  }

  void _confirmDelete(Category category) {
    Get.dialog(
      AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: Text('هل أنت متأكد من حذف القسم "${category.name}"؟'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Get.back();
              controller.removeCategory(category);
            },
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('الأقسام'),
            Text(
              controller.userEmail,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'تحديث',
            icon: const Icon(Icons.refresh),
            onPressed: controller.fetchCategories,
          ),
          IconButton(
            tooltip: 'تسجيل الخروج',
            icon: const Icon(Icons.logout),
            onPressed: controller.logout,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddDialog,
        icon: const Icon(Icons.add),
        label: const Text('قسم جديد'),
      ),
      body: Obx(() {
        // 1. حالة التحميل الأولى
        if (controller.isLoading.value && controller.categories.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        // 2. حالة الخطأ مع إمكانية السحب للتحديث أو إعادة المحاولة
        if (controller.errorMessage.value != null &&
            controller.categories.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.fetchCategories,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.65,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 64,
                            color: Colors.red,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            controller.errorMessage.value!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            onPressed: controller.fetchCategories,
                            icon: const Icon(Icons.refresh),
                            label: const Text('إعادة المحاولة'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        // 3. حالة الفراغ مع السحب للتحديث
        if (controller.categories.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.fetchCategories,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.65,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.category_outlined,
                          size: 64,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'لا توجد أقسام حالياً',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                        const SizedBox(height: 16),
                        OutlinedButton.icon(
                          onPressed: _openAddDialog,
                          icon: const Icon(Icons.add),
                          label: const Text('إضافة أول قسم'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        // 4. عرض القائمة مع Pull-to-Refresh
        return RefreshIndicator(
          onRefresh: controller.fetchCategories,
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
            itemCount: controller.categories.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final category = controller.categories[index];
              return Card(
                elevation: 1,
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text('${category.id}'),
                  ),
                  title: Text(
                    category.name,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'تعديل',
                        icon: const Icon(Icons.edit_outlined, color: Colors.blue),
                        onPressed: () => _openEditDialog(category),
                      ),
                      IconButton(
                        tooltip: 'حذف',
                        icon: const Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () => _confirmDelete(category),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}