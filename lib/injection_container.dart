
import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'core/network/dio_client.dart';


import 'features/products/data/datasources/product_remote_data_source.dart';
import 'features/products/data/repositories/product_repository_impl.dart';
import 'features/products/domain/repositories/product_repository.dart';
import 'features/products/domain/usecases/get_products.dart';
import 'features/products/domain/usecases/search_products.dart';
import 'features/products/domain/usecases/get_categories.dart';
import 'features/products/domain/usecases/get_products_by_category.dart';
import 'features/products/presentation/bloc/product_bloc.dart';



import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/register_user.dart';
import 'features/auth/domain/usecases/login_user.dart';
import 'features/auth/domain/usecases/logout_user.dart';
import 'features/auth/domain/usecases/google_sign_in_user.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';



import 'features/cart/data/datasources/cart_remote_data_source.dart';
import 'features/cart/data/repositories/cart_repository_impl.dart';
import 'features/cart/domain/repositories/cart_repository.dart';

import 'features/cart/domain/usecases/add_to_cart.dart';
import 'features/cart/domain/usecases/remove_from_cart.dart';
import 'features/cart/domain/usecases/update_cart_quantity.dart';
import 'features/cart/domain/usecases/get_cart.dart';
import 'features/cart/domain/usecases/clear_cart.dart';
import 'features/cart/domain/usecases/save_for_later.dart';
import 'features/cart/domain/usecases/move_to_cart.dart';
import 'features/cart/domain/usecases/get_saved_items.dart';
import 'features/cart/domain/usecases/remove_saved_item.dart';

import 'features/cart/presentation/bloc/cart_bloc.dart';

import 'features/vouchers/data/datasources/voucher_local_data_source.dart';
import 'features/vouchers/data/repositories/voucher_repository_impl.dart';
import 'features/vouchers/domain/repositories/voucher_repository.dart';
import 'features/vouchers/domain/usecases/validate_voucher.dart';
import 'features/vouchers/presentation/bloc/voucher_bloc.dart';
import 'package:shopmate/features/wishlist/data/datasources/wishlist_remote_data_source.dart';
import 'package:shopmate/features/wishlist/data/repositories/wishlist_repository_impl.dart';
import 'package:shopmate/features/wishlist/domain/repositories/wishlist_repository.dart';
import 'package:shopmate/features/wishlist/domain/usecases/add_to_wishlist.dart';
import 'package:shopmate/features/wishlist/domain/usecases/remove_from_wishlist.dart';
import 'package:shopmate/features/wishlist/domain/usecases/get_wishlist.dart';
import 'package:shopmate/features/wishlist/domain/usecases/check_wishlist.dart';
import 'package:shopmate/features/wishlist/presentation/bloc/wishlist_bloc.dart';


import 'features/orders/data/datasources/order_remote_data_source.dart';
import 'features/orders/data/repositories/order_repository_impl.dart';
import 'features/orders/domain/repositories/order_repository.dart';

import 'features/orders/domain/usecases/place_order.dart';
import 'features/orders/domain/usecases/get_orders.dart';
import 'features/orders/domain/usecases/get_order_details.dart';

import 'features/orders/presentation/bloc/order_bloc.dart';
import 'features/profile/data/datasources/profile_remote_data_source.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';

import 'features/profile/domain/repositories/profile_repository.dart';
import 'features/profile/domain/usecases/get_profile.dart';
import 'features/profile/domain/usecases/update_profile.dart';
import 'features/profile/domain/usecases/get_addresses.dart';
import 'features/profile/domain/usecases/save_address.dart';
import 'features/profile/domain/usecases/delete_address.dart';

import 'features/profile/presentation/bloc/profile_bloc.dart';
import 'features/ai_assistant/data/datasources/gemini_remote_data_source.dart';
import 'features/ai_assistant/data/repositories/ai_assistant_repository_impl.dart';
import 'features/ai_assistant/domain/repositories/ai_assistant_repository.dart';
import 'features/ai_assistant/domain/usecases/get_ai_response.dart';
import 'features/ai_assistant/presentation/bloc/ai_assistant_bloc.dart';
import 'features/orders/domain/usecases/request_return.dart';
import 'features/orders/domain/usecases/cancel_order.dart';



final sl = GetIt.instance;

Future<void> init() async {



  sl.registerLazySingleton<DioClient>(
        () => DioClient(),
  );



  sl.registerLazySingleton<ProductRemoteDataSource>(
        () => ProductRemoteDataSource(dioClient: sl()),
  );

  sl.registerLazySingleton<ProductRepository>(
        () => ProductRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<GetProducts>(
        () => GetProducts(sl()),
  );

  sl.registerLazySingleton<SearchProducts>(
        () => SearchProducts(sl()),
  );

  sl.registerLazySingleton<GetCategories>(
        () => GetCategories(sl()),
  );

  sl.registerLazySingleton<GetProductsByCategory>(
        () => GetProductsByCategory(sl()),
  );

  sl.registerFactory<ProductBloc>(
        () => ProductBloc(
      getProducts: sl(),
      searchProducts: sl(),
      getCategories: sl(),
      getProductsByCategory: sl(),
    ),
  );



  sl.registerLazySingleton<FirebaseAuth>(
        () => FirebaseAuth.instance,
  );

  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSource(firebaseAuth: sl()),
  );

  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<RegisterUser>(
        () => RegisterUser(sl()),
  );

  sl.registerLazySingleton<LoginUser>(
        () => LoginUser(sl()),
  );

  sl.registerLazySingleton<LogoutUser>(
        () => LogoutUser(sl()),
  );

  sl.registerLazySingleton<GoogleSignInUser>(
        () => GoogleSignInUser(sl()),
  );

  sl.registerFactory<AuthBloc>(
        () => AuthBloc(
      registerUser: sl(),
      loginUser: sl(),
      logoutUser: sl(),
      googleSignInUser: sl(),
    ),
  );



  sl.registerLazySingleton<FirebaseFirestore>(
        () => FirebaseFirestore.instance,
  );

  sl.registerLazySingleton<CartRemoteDataSource>(
        () => CartRemoteDataSource(
      firestore: sl(),
      auth: sl(),
    ),
  );

  sl.registerLazySingleton<CartRepository>(
        () => CartRepositoryImpl(
      remoteDataSource: sl(),
    ),
  );


  sl.registerLazySingleton<AddToCart>(
        () => AddToCart(sl()),
  );

  sl.registerLazySingleton<RemoveFromCart>(
        () => RemoveFromCart(sl()),
  );

  sl.registerLazySingleton<UpdateCartQuantity>(
        () => UpdateCartQuantity(sl()),
  );

  sl.registerLazySingleton<GetCart>(
        () => GetCart(sl()),
  );

  sl.registerLazySingleton<ClearCart>(
        () => ClearCart(sl()),
  );

  sl.registerLazySingleton<SaveForLater>(
        () => SaveForLater(sl()),
  );

  sl.registerLazySingleton<MoveToCart>(
        () => MoveToCart(sl()),
  );

  sl.registerLazySingleton<GetSavedItems>(
        () => GetSavedItems(sl()),
  );

  sl.registerLazySingleton<RemoveSavedItem>(
        () => RemoveSavedItem(sl()),
  );


  sl.registerLazySingleton<VoucherLocalDataSource>(
        () => VoucherLocalDataSource(),
  );


  sl.registerLazySingleton<VoucherRepository>(
        () => VoucherRepositoryImpl(
      localDataSource: sl(),
    ),
  );


  sl.registerLazySingleton<ValidateVoucher>(
        () => ValidateVoucher(sl()),
  );


  sl.registerFactory<VoucherBloc>(
        () => VoucherBloc(
      validateVoucher: sl(),
    ),
  );




  sl.registerFactory<CartBloc>(
        () => CartBloc(
      addToCart: sl(),
      removeFromCart: sl(),
      updateCartQuantity: sl(),
      getCart: sl(),
      clearCart: sl(),
      saveForLater: sl(),
      moveToCart: sl(),
      getSavedItems: sl(),
      removeSavedItem: sl(),
    ),
  );


  sl.registerLazySingleton<WishlistRemoteDataSource>(
        () => WishlistRemoteDataSource(
      firestore: sl(),
      auth: sl(),
    ),
  );


  sl.registerLazySingleton<WishlistRepository>(
        () => WishlistRepositoryImpl(
      remoteDataSource: sl(),
    ),
  );


  sl.registerLazySingleton<AddToWishlist>(
        () => AddToWishlist(sl()),
  );

  sl.registerLazySingleton<RemoveFromWishlist>(
        () => RemoveFromWishlist(sl()),
  );

  sl.registerLazySingleton<GetWishlist>(
        () => GetWishlist(sl()),
  );

  sl.registerLazySingleton<CheckWishlist>(
        () => CheckWishlist(sl()),
  );


  sl.registerFactory<WishlistBloc>(
        () => WishlistBloc(
      addToWishlist: sl(),
      removeFromWishlist: sl(),
      getWishlist: sl(),
      checkWishlist: sl(),
    ),
  );


  sl.registerLazySingleton<OrderRemoteDataSource>(
        () => OrderRemoteDataSource(
      firestore: sl(),
      auth: sl(),
    ),
  );


  sl.registerLazySingleton<OrderRepository>(
        () => OrderRepositoryImpl(
      remoteDataSource: sl(),
    ),
  );

// Use cases
  sl.registerLazySingleton<PlaceOrder>(
        () => PlaceOrder(sl()),
  );

  sl.registerLazySingleton<GetOrders>(
        () => GetOrders(sl()),
  );

  sl.registerLazySingleton<GetOrderDetails>(
        () => GetOrderDetails(sl()),
  );
  sl.registerLazySingleton<RequestReturn>(
        () => RequestReturn(sl()),
  );
  sl.registerLazySingleton<CancelOrder>(
        () => CancelOrder(sl()),
  );


  sl.registerFactory<OrderBloc>(
        () => OrderBloc(
      placeOrder: sl(),
      getOrders: sl(),
      getOrderDetails: sl(),
          requestReturn: sl(),
          cancelOrder: sl(),
    ),
  );

  sl.registerLazySingleton<ProfileRemoteDataSource>(
        () => ProfileRemoteDataSource(
      firestore: sl(),
      auth: sl(),
    ),
  );


  sl.registerLazySingleton<ProfileRepository>(
        () => ProfileRepositoryImpl(
      remoteDataSource: sl(),
    ),
  );


  sl.registerLazySingleton(() => GetProfile(sl()));
  sl.registerLazySingleton(() => UpdateProfile(sl()));
  sl.registerLazySingleton(() => GetAddresses(sl()));
  sl.registerLazySingleton(() => SaveAddress(sl()));
  sl.registerLazySingleton(() => DeleteAddress(sl()));


  sl.registerFactory<ProfileBloc>(
        () => ProfileBloc(
      getProfile: sl(),
      updateProfile: sl(),
      getAddresses: sl(),
      saveAddress: sl(),
      deleteAddress: sl(),
    ),
  );




  sl.registerLazySingleton<GeminiRemoteDataSource>(
        () => GeminiRemoteDataSource(),
  );


  sl.registerLazySingleton<AiAssistantRepository>(
        () => AiAssistantRepositoryImpl(
      remoteDataSource: sl(),
    ),
  );


  sl.registerLazySingleton<GetAiResponse>(
        () => GetAiResponse(sl()),
  );


  sl.registerFactory<AiAssistantBloc>(
        () => AiAssistantBloc(
      getAiResponse: sl(),
      getProducts: sl(),
    ),
  );
}
