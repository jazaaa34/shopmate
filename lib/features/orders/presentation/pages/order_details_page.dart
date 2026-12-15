
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/order.dart';
import '../bloc/order_bloc.dart';
import '../bloc/order_event.dart';
import '../bloc/order_state.dart';
import '../widgets/order_product_item.dart';
import '../widgets/order_detail_row.dart';
import '../widgets/order_price_row.dart';
import '../widgets/order_status_badge.dart';
import '../widgets/order_total_section.dart';

class OrderDetailsPage extends StatefulWidget  {
  final OrderEntity order;

  const OrderDetailsPage({
    super.key,
    required this.order,
  });

  @override
  State<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends State<OrderDetailsPage> {
  @override
  void initState() {
    super.initState();

    context.read<OrderBloc>().add(
      LoadOrderDetailsEvent(widget.order.orderId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Details'),
        centerTitle: true,
      ),
      body: BlocConsumer<OrderBloc, OrderState>(
        listener: (context, state) {
          if (state is ReturnRequestSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Return requested successfully'),
              ),
            );

            context.read<OrderBloc>().add(
              LoadOrderDetailsEvent(widget.order.orderId),
            );
          }

          if (state is CancelOrderSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Order cancelled successfully'),
              ),
            );

            context.read<OrderBloc>().add(
              LoadOrderDetailsEvent(widget.order.orderId),
            );
          }

          if (state is OrderFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          if (state is OrderLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is OrderDetailsLoaded) {
            final order = state.order;


      return SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order #${order.orderId}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Date: ${order.createdAt.toLocal().toString().substring(0, 16)}',
              style: const TextStyle(color: Colors.grey),
            ),

            const Divider(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Order Status'),
                OrderStatusBadge(status: order.orderStatus),
              ],
            ),

            const SizedBox(height: 12),

            OrderDetailRow(
              title: 'Payment Status',
              value: order.paymentStatus,
            ),

            OrderDetailRow(
              title: 'Payment Method',
              value: order.paymentMethod,
            ),
            OrderDetailRow(
              title: 'Return Status',
              value: order.returnStatus,
            ),

            const Divider(height: 30),

            const Text(
              'Ordered Products',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            ...order.items.map(
                  (item) => OrderProductItem(item: item),
            ),

            const Divider(height: 30),

            const Text(
              'Delivery Address',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(order.address),

            const Divider(height: 30),

            const Text(
              'Price Details',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            OrderPriceRow(
              title: 'Subtotal',
              amount: order.subtotal,
            ),

            OrderPriceRow(
              title: 'Discount',
              amount: -order.discount,
            ),

            OrderPriceRow(
              title: 'Delivery Charge',
              amount: order.deliveryCharge,
            ),

            const Divider(),

            OrderTotalSection(
              totalAmount: order.totalAmount,
            ),
          ],
      ),
    );
  }
  return const Center(
  child: Text('Unable to load order details'),
  );
},
),
);
}
}

