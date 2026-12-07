import 'package:ecommerce_flutter/src/domain/models/User.dart';
import 'package:equatable/equatable.dart';

// Recuerda importar tu modelo User aquí, por ejemplo:
// import 'package:tu_proyecto/src/domain/models/user.dart';

class ProfileInfoState extends Equatable {
  final User? user;

  const ProfileInfoState({this.user});

  ProfileInfoState copyWith({User? user}) {
    return ProfileInfoState(user: user ?? this.user);
  }

  @override
  List<Object?> get props => [user];
}
