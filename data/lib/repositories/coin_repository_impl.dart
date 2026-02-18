import 'package:data/providers/api_provider.dart';
import 'package:domain/repositories/coin_repository.dart';

class CoinRepositoryImpl extends CoinRepository {

  final ApiProvider apiProvider;

  CoinRepositoryImpl({required this.apiProvider});

  @override
  Future<dynamic> fetchCoins() {
    // TODO: @kubicki - should be extracted to const / endpoints list
    return apiProvider.get("https://crypto-api-demo-220170403646.europe-west1.run.app/");
  }
}