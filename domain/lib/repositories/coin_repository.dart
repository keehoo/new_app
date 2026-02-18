import 'package:domain/model/data_model.dart';

abstract class CoinRepository {

  Future<List<CoinData>> fetchCoins();

}