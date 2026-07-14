import 'package:bloc/bloc.dart';

import '../../model/data.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final CartData cart = CartData();

  Future<void> addCartCubit({required String id}) async {
    try {
      final response = await cart.addCart(id: id);
      emit(CartAddSuccess(response));
    } catch (e) {
      emit(CartError("Failed to add cart: $e"));
    }
  }

  Future<void> getCartCubit() async {
    try {
      final response = await cart.getData();
      emit(CartGetSuccess(response));
    } catch (e) {
      emit(CartError("Failed to fetch cart: $e"));
    }
  }
}
