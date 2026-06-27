// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personal_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PersonalInfo _$PersonalInfoFromJson(Map<String, dynamic> json) => PersonalInfo(
  fullName: json['fullName'] as String? ?? '',
  email: json['email'] as String? ?? '',
  phone: json['phone'] as String? ?? '',
  address: json['address'] as String? ?? '',
  linkedIn: json['linkedIn'] as String? ?? '',
  github: json['github'] as String? ?? '',
  portfolio: json['portfolio'] as String? ?? '',
  jobTitle: json['jobTitle'] as String? ?? '',
);

Map<String, dynamic> _$PersonalInfoToJson(PersonalInfo instance) =>
    <String, dynamic>{
      'fullName': instance.fullName,
      'email': instance.email,
      'phone': instance.phone,
      'address': instance.address,
      'linkedIn': instance.linkedIn,
      'github': instance.github,
      'portfolio': instance.portfolio,
      'jobTitle': instance.jobTitle,
    };
