import 'package:json_annotation/json_annotation.dart';

part 'personal_info.g.dart';

@JsonSerializable()
class PersonalInfo {
  const PersonalInfo({
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.address = '',
    this.linkedIn = '',
    this.github = '',
    this.portfolio = '',
    this.jobTitle = '',
  });

  factory PersonalInfo.fromJson(Map<String, dynamic> json) =>
      _$PersonalInfoFromJson(json);

  final String fullName;
  final String email;
  final String phone;
  final String address;
  final String linkedIn;
  final String github;
  final String portfolio;
  final String jobTitle;

  Map<String, dynamic> toJson() => _$PersonalInfoToJson(this);

  PersonalInfo copyWith({
    String? fullName,
    String? email,
    String? phone,
    String? address,
    String? linkedIn,
    String? github,
    String? portfolio,
    String? jobTitle,
  }) {
    return PersonalInfo(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      linkedIn: linkedIn ?? this.linkedIn,
      github: github ?? this.github,
      portfolio: portfolio ?? this.portfolio,
      jobTitle: jobTitle ?? this.jobTitle,
    );
  }
}
