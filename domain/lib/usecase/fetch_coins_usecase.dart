import 'package:domain/repositories/coin_repository.dart';

class FetchCoinsUsecase {

  final CoinRepository repository;

  FetchCoinsUsecase({required this.repository});

  Future<dynamic> call() {
    return repository.fetchCoins();
  }

}