import 'package:json_annotation/json_annotation.dart';

part 'price_snapshot.g.dart';

@JsonSerializable()
class PriceSnapshot {
  final String id;
  final String networkId;
  final String assetSymbol;
  final double price;
  final double liquidity;
  final double utilizationRate;
  final DateTime timestamp;

  PriceSnapshot({
    required this.id,
    required this.networkId,
    required this.assetSymbol,
    required this.price,
    required this.liquidity,
    required this.utilizationRate,
    required this.timestamp,
  });

  factory PriceSnapshot.fromJson(Map<String, dynamic> json) => _$PriceSnapshotFromJson(json);

  Map<String, dynamic> toJson() => _$PriceSnapshotToJson(this);
}