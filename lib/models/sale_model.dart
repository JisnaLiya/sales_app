class SaleModel {
final String id;
final String customerName;
final String invoiceNo;
final double total;
final DateTime date;


SaleModel({
required this.id,
required this.customerName,
required this.invoiceNo,
required this.total,
required this.date,
});


factory SaleModel.fromJson(Map<String, dynamic> json) {
return SaleModel(
id: json['id'].toString(),
customerName: json['CustomerName']?.toString() ?? 'Customer',
invoiceNo: json['VoucherNo']?.toString() ?? 'INV',
total: (json['GrandTotal'] is num) ? (json['GrandTotal'] as num).toDouble() : 0.0,
date: DateTime.tryParse(json['Date']?.toString() ?? '') ?? DateTime.now(),
);
}
}