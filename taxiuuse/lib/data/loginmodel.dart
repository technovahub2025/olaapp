class Loginmodel {

  final String email;
  final String password;

  Loginmodel({
   
    required this.email,
    required this.password,
  });

  factory Loginmodel.fromJson(Map<String, dynamic> json) {
    return Loginmodel(
     
      email: json['email'],
      password: json['password'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
    
      "email": email,
      "password": password,
    };
  }
}
