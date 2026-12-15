
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/place_order.dart';
import '../../domain/usecases/get_orders.dart';
import '../../domain/usecases/get_order_details.dart';
import 'order_event.dart';
import 'order_state.dart';
import '../../domain/usecases/request_return.dart';
import '../../domain/usecases/cancel_order.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final PlaceOrder placeOrder;
  final GetOrders getOrders;
  final GetOrderDetails getOrderDetails;
  final RequestReturn requestReturn;
  final CancelOrder cancelOrder;


  OrderBloc({
    required this.placeOrder,
    required this.getOrders,
    required this.getOrderDetails,
    required this.requestReturn,
    required this.cancelOrder,
  }) : super(OrderInitial()) {
    on<PlaceOrderEvent>(_onPlaceOrder);
    on<LoadOrdersEvent>(_onLoadOrders);
    on<LoadOrderDetailsEvent>(_onLoadOrderDetails);
    on<RequestReturnEvent>(_onRequestReturn);
    on<CancelOrderEvent>(_onCancelOrder);
  }


  Future<void> _onPlaceOrder(
      PlaceOrderEvent event,
      Emitter<OrderState> emit,
      ) async {
    emit(OrderLoading());

    try {
      await placeOrder(event.order);
      emit(OrderPlacedSuccess(event.order.orderId));
    } catch (e) {
      emit(OrderFailure(e.toString()));
    }
  }


  Future<void> _onLoadOrders(
      LoadOrdersEvent event,
      Emitter<OrderState> emit,
      ) async {

    emit(OrderLoading());

    await emit.forEach(
      getOrders(),
      onData: (orders) => OrdersLoaded(orders),
      onError: (error, stackTrace) =>
          OrderFailure(error.toString()),
    );
  }


  Future<void> _onLoadOrderDetails(
      LoadOrderDetailsEvent event,
      Emitter<OrderState> emit,
      ) async {
    emit(OrderLoading());

    try {
      final order = await getOrderDetails(event.orderId);

      if (order == null) {
        emit(const OrderFailure('Order not found'));
      } else {
        emit(OrderDetailsLoaded(order));
      }
    } catch (e) {
      emit(OrderFailure(e.toString()));
    }
  }
  Future<void> _onRequestReturn(
      RequestReturnEvent event,
      Emitter<OrderState> emit,
      ) async {
    try {
      await requestReturn(event.orderId);
      emit(ReturnRequestSuccess(event.orderId));
    } catch (e) {
      emit(OrderFailure(e.toString()));
    }
  }
  Future<void> _onCancelOrder(
      CancelOrderEvent event,
      Emitter<OrderState> emit,
      ) async {
    try {
      await cancelOrder(event.orderId);

      emit(CancelOrderSuccess(event.orderId));
    } catch (e) {
      emit(OrderFailure(e.toString()));
    }
  }
}
