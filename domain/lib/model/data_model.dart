/// from_coin : {"id":1,"symbol":"BTC","name":"Bitcoin"}
/// to_coin : {"id":2,"symbol":"ETH","name":"Etherium"}
/// Value : 0.53555846

class DataModel {
  DataModel({
      this.fromCoin, 
      this.toCoin, 
      this.value,});

  DataModel.fromJson(dynamic json) {
    fromCoin = json['from_coin'] != null ? FromCoin.fromJson(json['from_coin']) : null;
    toCoin = json['to_coin'] != null ? ToCoin.fromJson(json['to_coin']) : null;
    value = json['Value'];
  }
  FromCoin? fromCoin;
  ToCoin? toCoin;
  num? value;
DataModel copyWith({  FromCoin? fromCoin,
  ToCoin? toCoin,
  num? value,
}) => DataModel(  fromCoin: fromCoin ?? this.fromCoin,
  toCoin: toCoin ?? this.toCoin,
  value: value ?? this.value,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (fromCoin != null) {
      map['from_coin'] = fromCoin?.toJson();
    }
    if (toCoin != null) {
      map['to_coin'] = toCoin?.toJson();
    }
    map['Value'] = value;
    return map;
  }

}

/// id : 2
/// symbol : "ETH"
/// name : "Etherium"

class ToCoin {
  ToCoin({
      this.id, 
      this.symbol, 
      this.name,});

  ToCoin.fromJson(dynamic json) {
    id = json['id'];
    symbol = json['symbol'];
    name = json['name'];
  }
  num? id;
  String? symbol;
  String? name;
ToCoin copyWith({  num? id,
  String? symbol,
  String? name,
}) => ToCoin(  id: id ?? this.id,
  symbol: symbol ?? this.symbol,
  name: name ?? this.name,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['symbol'] = symbol;
    map['name'] = name;
    return map;
  }

}

/// id : 1
/// symbol : "BTC"
/// name : "Bitcoin"

class FromCoin {
  FromCoin({
      this.id, 
      this.symbol, 
      this.name,});

  FromCoin.fromJson(dynamic json) {
    id = json['id'];
    symbol = json['symbol'];
    name = json['name'];
  }
  num? id;
  String? symbol;
  String? name;
FromCoin copyWith({  num? id,
  String? symbol,
  String? name,
}) => FromCoin(  id: id ?? this.id,
  symbol: symbol ?? this.symbol,
  name: name ?? this.name,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['symbol'] = symbol;
    map['name'] = name;
    return map;
  }

}