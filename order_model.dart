
class Order {
  int? id;
  String customerName;
  String phone;
  int shirtQty;
  int pantQty;
  double total;
  double advance;
  double balance;
  String status;

  Order({
    this.id,
    required this.customerName,
    required this.phone,
    required this.shirtQty,
    required this.pantQty,
    required this.total,
    required this.advance,
    required this.balance,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customerName': customerName,
      'phone': phone,
      'shirtQty': shirtQty,
      'pantQty': pantQty,
      'total': total,
      'advance': advance,
      'balance': balance,
      'status': status,
    };
  }

  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      id: map['id'],
      customerName: map['customerName'],
      phone: map['phone'],
      shirtQty: map['shirtQty'],
      pantQty: map['pantQty'],
      total: map['total'],
      advance: map['advance'],
      balance: map['balance'],
      status: map['status'],
    );
  }
}
