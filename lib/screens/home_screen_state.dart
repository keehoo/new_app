part of 'home_screen_cubit.dart';

class HomeScreenState extends Equatable {
  const HomeScreenState({this.coinData});

  final List<CoinData>? coinData;

  @override
  List<Object?> get props => [coinData];

  HomeScreenState copyWith({
    List<CoinData>? coinData,
  }) {
    return HomeScreenState(
      coinData: coinData ?? this.coinData,
    );
  }
}
