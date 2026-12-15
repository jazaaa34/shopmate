
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/order_bloc.dart';
import '../bloc/order_event.dart';
import '../bloc/order_state.dart';
import '../widgets/order_card.dart';

class OrderHistoryPage extends StatefulWidget {
  const OrderHistoryPage({super.key});

  @override
  State<OrderHistoryPage> createState() =>
      _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {
  List<dynamic> _lastOrders = [];

  @override
  void initState() {
    super.initState();
    context.read<OrderBloc>().add(LoadOrdersEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
        centerTitle: true,
      ),
      body: BlocConsumer<OrderBloc, OrderState>(
          listener: (context, state) {

            if (state is ReturnRequestSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Return request submitted successfully'),
                  backgroundColor: Colors.green,
                ),
              );


              context.read<OrderBloc>().add(LoadOrdersEvent());
            }

            if (state is CancelOrderSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Order cancelled successfully'),
                  backgroundColor: Colors.green,
                ),
              );


              context.read<OrderBloc>().add(LoadOrdersEvent());
            }

            if (state is OrderFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },


        builder: (context, state) {
          if (state is OrdersLoaded) {
            _lastOrders = state.orders;
          }

          if (state is OrderLoading && _lastOrders.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is OrderFailure && _lastOrders.isEmpty) {
            return Center(
              child: Text(state.message),
            );
          }

          if (_lastOrders.isEmpty) {
            return const Center(
              child: Text('You have no orders yet'),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<OrderBloc>().add(LoadOrdersEvent());
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _lastOrders.length,
              itemBuilder: (context, index) {
                return OrderCard(
                  order: _lastOrders[index],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
