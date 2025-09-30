class OrderModel {
  final String id;
  final String date;
  final String time;
  final String type;
  final String groupName;
  final String pharmacyName;
  final String agentName;
  final double amount;
  
  const OrderModel({
    required this.id,
    required this.date,
    required this.time,
    required this.type,
    required this.groupName,
    required this.pharmacyName,
    required this.agentName,
    required this.amount,
  });
}