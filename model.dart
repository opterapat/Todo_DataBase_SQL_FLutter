class UserModel {
  String? id;
  String? name;
  String? email;
  String? phone;
  String? address;

  UserModel({this.id, this.name, this.email, this.phone, this.address});

  // ฟังก์ชันสำหรับแปลง JSON จาก API มาเป็น Object ของ Class นี้
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'].toString(),
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      address: json['address'],
    );
  }

  // ฟังก์ชันสำหรับแปลง Object กลับเป็น JSON เพื่อส่งไปที่ API
  Map<String, dynamic> toJson() {
    return {
      "inputName": name,
      "inputEmail": email,
      "inputPhone": phone,
      "inputaddress": address,
    };
  }
}