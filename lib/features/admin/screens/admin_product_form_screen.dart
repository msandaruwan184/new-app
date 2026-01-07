import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/common_widgets/app_button.dart';
import '../../../core/common_widgets/app_text_field.dart';
import '../controllers/admin_products_controller.dart';

class AdminProductFormScreen extends ConsumerStatefulWidget {
  const AdminProductFormScreen({super.key, this.productId});

  final String? productId;

  @override
  ConsumerState<AdminProductFormScreen> createState() =>
      _AdminProductFormScreenState();
}

class _AdminProductFormScreenState
    extends ConsumerState<AdminProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _stockController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final products = ref.watch(adminProductsProvider).value ?? [];
    final existing = products
        .where((product) => product.id == widget.productId)
        .cast()
        .toList();
    final isEditing = existing.isNotEmpty;
    final product = isEditing
        ? existing.first
        : ref.read(adminProductsControllerProvider.notifier).createDraft();

    if (isEditing && _titleController.text.isEmpty) {
      _titleController.text = product.title;
      _descriptionController.text = product.description;
      _priceController.text = product.price.toString();
      _stockController.text = product.stock.toString();
    }

    final isLoading = ref.watch(adminProductsControllerProvider).isLoading;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Product' : 'Add Product')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              AppTextField(
                label: 'Title',
                controller: _titleController,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              AppTextField(
                label: 'Description',
                controller: _descriptionController,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              AppTextField(
                label: 'Price',
                controller: _priceController,
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              AppTextField(
                label: 'Stock',
                controller: _stockController,
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 20),
              AppButton(
                label: isEditing ? 'Update Product' : 'Save Product',
                isLoading: isLoading,
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) return;
                  final updated = product.copyWith(
                    title: _titleController.text.trim(),
                    description: _descriptionController.text.trim(),
                    price: double.tryParse(_priceController.text) ?? 0,
                    stock: int.tryParse(_stockController.text) ?? 0,
                    updatedAt: DateTime.now(),
                  );
                  await ref
                      .read(adminProductsControllerProvider.notifier)
                      .saveProduct(updated);
                  if (context.mounted) {
                    Navigator.of(context).pop();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
