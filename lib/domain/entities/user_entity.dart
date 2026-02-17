class UserEntity {
  final String uid;
  final String? email;
  final String? displayName;
  final String? photoURL;

  UserEntity({
    required this.uid,
    this.email,
    this.displayName,
    this.photoURL,
  });

  // Usuario vacío para estado no autenticado
  static UserEntity empty = UserEntity(uid: '');

  bool get isEmpty => uid.isEmpty;
  bool get isNotEmpty => !isEmpty;

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'email': email,
    'displayName': displayName,
    'photoURL': photoURL,
  };

  factory UserEntity.fromJson(Map<String, dynamic> json) => UserEntity(
    uid: json['uid'] ?? '',
    email: json['email'],
    displayName: json['displayName'],
    photoURL: json['photoURL'],
  );
}