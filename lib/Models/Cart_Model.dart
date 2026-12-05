class CartModel {
  bool status;
  String message;
  List<dynamic> data;

  CartModel({required this.status, required this.message, required this.data});

  factory CartModel.FromJSON(Map<String, dynamic> json) {
    return CartModel(
      status: json["status"],
      message: json["message"],
      data: json["data"] ?? [],
    );
  }
}
