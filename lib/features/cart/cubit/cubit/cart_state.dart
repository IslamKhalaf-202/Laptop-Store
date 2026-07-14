part of 'cart_cubit.dart';

sealed class CartState {}

final class CartInitial extends CartState {}

final class CartAddSuccess extends CartState {
  final dynamic data;
  CartAddSuccess(this.data);
}

final class CartGetSuccess extends CartState {
  final dynamic data;
  CartGetSuccess(this.data);
}

final class CartError extends CartState {
  final String message;
  CartError(this.message);
}
