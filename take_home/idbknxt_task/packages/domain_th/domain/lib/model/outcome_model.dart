import 'package:equatable/equatable.dart';

class OutcomeModel extends Equatable {
  const OutcomeModel({required this.title});
  final String title;

  factory OutcomeModel.fromJson(Map<String, dynamic> json) {
    return OutcomeModel(title: json['title']);
  }

  Map<String, dynamic> toJson() {
    return {'title': title};
  }

  @override
  List<Object?> get props => [title];
}
