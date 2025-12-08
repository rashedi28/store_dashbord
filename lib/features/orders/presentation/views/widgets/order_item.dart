import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../../../core/enums/order_enum.dart';
import '../../../domain/entities/data/models/order_entity.dart';
import 'order_action_buttons.dart';

class OrderItemWidget extends StatelessWidget {
  final OrderEntity orderEntity;

  const OrderItemWidget({super.key, required this.orderEntity});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Total Price
            Row(
              children: [
                Text(
                  'السعر الإجمالي:  ${orderEntity.totalPrice.toStringAsFixed(2)} ريال',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.green,
                  ),
                ),
                const Spacer(),
                // Order Status
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: orderEntity.status == OrderStatusEnum.pending
                        ? Colors.orange
                        : orderEntity.status == OrderStatusEnum.accepted
                            ? Colors.green
                            : orderEntity.status == OrderStatusEnum.delivered
                                ? Colors.blue
                                : orderEntity.status == OrderStatusEnum.rejected
                                    ? Colors.red
                                    : Colors.grey,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    // orderModel.status.name,
                    getOrderStutes(),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // User ID
            Text(
              'معرف المستخدم: ${orderEntity.uId}',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 8),

            // Shipping Address
            const Text(
              'عنوان الشحن:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              orderEntity.shippingAddressModel.toString(),
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),
            // Payment Method
            Text(
              'طريقة الدفع: ${orderEntity.paymentMethod}',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 16),

            // Order Products
            const Text(
              'المنتجات:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: orderEntity.orderProducts.length,
              itemBuilder: (context, index) {
                final product = orderEntity.orderProducts[index];
                return ListTile(
                  leading: CachedNetworkImage(
                    imageUrl: product.imageUrl,
                    placeholder: (context, url) => const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator()),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
                  title: Text(product.name),
                  subtitle: Text(
                    'الكمية: ${product.quantity} | السعر: ${product.price.toStringAsFixed(2)} ريال',
                  ),
                  trailing: Text(
                    '${(product.price * product.quantity).toStringAsFixed(2)} ريال',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.green),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),
            OrderActionButtons(orderEntity: orderEntity),
          ],
        ),
      ),
    );
  }

  String getOrderStutes() {
    if (orderEntity.status.name == OrderStatusEnum.pending.name) {
      return 'قيد الإنتظار';
    } else if (orderEntity.status.name == OrderStatusEnum.accepted.name) {
      return 'مقبول';
    } else if (orderEntity.status.name == OrderStatusEnum.delivered.name) {
      return 'تم التوصيل';
    } else if (orderEntity.status.name == OrderStatusEnum.rejected.name) {
      return 'مرفوض';
    } else {
      return '';
    }
  }
}
