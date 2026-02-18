import 'dart:convert';

import 'package:data/providers/api_provider.dart';
import 'package:domain/model/data_model.dart';
import 'package:domain/repositories/coin_repository.dart';

class CoinRepositoryImpl extends CoinRepository {
  final ApiProvider apiProvider;

  CoinRepositoryImpl({required this.apiProvider});

  @override
  Future<List<CoinData>> fetchCoins() async {
    // TODO: @kubicki - should be extracted to const / endpoints list
    final response = await apiProvider.get(
      "https://crypto-api-demo-220170403646.europe-west1.run.app/",
    );

    final mapped = (response.data as List).map((rs) {
      return CoinData.fromJson(rs);
    }).toList();

    return mapped;
  }
}
