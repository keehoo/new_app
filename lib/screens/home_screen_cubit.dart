import 'package:domain/model/data_model.dart';
import 'package:domain/usecase/fetch_coins_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_screen_state.dart';

class HomeScreenCubit extends Cubit<HomeScreenState> {
  HomeScreenCubit({required this.fetchCoinsUsecase}) : super(HomeScreenState());

  final FetchCoinsUsecase fetchCoinsUsecase;

  Future<void> init() async {
    final List<CoinData> coins = await fetchCoinsUsecase();

    emit((state.copyWith(coinData: coins)));
  }
}

