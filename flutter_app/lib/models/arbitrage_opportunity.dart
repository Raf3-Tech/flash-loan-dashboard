import 'dart:convert';

class ArbitrageOpportunity {
  final String id;
  final int sourceNetworkId;
  final int destinationNetworkId;
  final String assetSymbol;
  final double buyPrice;
  final double sellPrice;
  final double priceDifferencePct;
  final double potentialProfit;
  final bool isProfitable;
  final double profitabilityScore;
  final DateTime createdAt;
  final DateTime expiresAt;

  ArbitrageOpportunity({
    required this.id,
    required this.sourceNetworkId,
    required this.destinationNetworkId,
    required this.assetSymbol,
    required this.buyPrice,
    required this.sellPrice,
    required this.priceDifferencePct,
    required this.potentialProfit,
    required this.isProfitable,
    required this.profitabilityScore,
    required this.createdAt,
    required this.expiresAt,
  });

  factory ArbitrageOpportunity.fromJson(Map<String, dynamic> json) {
    return ArbitrageOpportunity(
      id: json['id'],
      sourceNetworkId: json['sourceNetworkId'],
      destinationNetworkId: json['destinationNetworkId'],
      assetSymbol: json['assetSymbol'],
      buyPrice: json['buyPrice'],
      sellPrice: json['sellPrice'],
      priceDifferencePct: json['priceDifferencePct'],
      potentialProfit: json['potentialProfit'],
      isProfitable: json['isProfitable'],
      profitabilityScore: json['profitabilityScore'],
      createdAt: DateTime.parse(json['createdAt']),
      expiresAt: DateTime.parse(json['expiresAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sourceNetworkId': sourceNetworkId,
      'destinationNetworkId': destinationNetworkId,
      'assetSymbol': assetSymbol,
      'buyPrice': buyPrice,
      'sellPrice': sellPrice,
      'priceDifferencePct': priceDifferencePct,
      'potentialProfit': potentialProfit,
      'isProfitable': isProfitable,
      'profitabilityScore': profitabilityScore,
      'createdAt': createdAt.toIso8601String(),
      'expiresAt': expiresAt.toIso8601String(),
    };
  }
}