import 'package:domain/model/data_model.dart';
import 'package:domain/repositories/coin_repository.dart';

class FetchCoinsUsecase {
  final CoinRepository repository;

  FetchCoinsUsecase({required this.repository});

  Future<List<CoinData>> call() {
    return repository.fetchCoins();
  }
}
