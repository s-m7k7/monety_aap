
class SchoolModel {
  final int? id;
  final int userId;
  final String schoolName;
  final String block;
  final String district;
  final String udiseCode;
  final String schoolCode;
  final String session;
  final String signatureType;
  final String signaturePath;
  final String logoPath;

  SchoolModel({
    this.id,
    required this.userId,
    required this.schoolName,
    required this.block,
    required this.district,
    required this.udiseCode,
    required this.schoolCode,
    required this.session,
    required this.signatureType,
    required this.signaturePath,
    required this.logoPath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'school_name': schoolName,
      'block': block,
      'district': district,
      'udise_code': udiseCode,
      'school_code': schoolCode,
      'session': session,
      'signature_type': signatureType,
      'signature_path': signaturePath,
      'logo_path': logoPath,
    };
  }

  factory SchoolModel.fromMap(Map<String, dynamic> map) {
    return SchoolModel(
      id: map['id'],
      userId: map['user_id'],
      schoolName: map['school_name'],
      block: map['block'],
      district: map['district'],
      udiseCode: map['udise_code'],
      schoolCode: map['school_code'],
      session: map['session'],
      signatureType: map['signature_type'],
      signaturePath: map['signature_path'] ?? '',
      logoPath: map['logo_path'] ?? '',
    );
  }
}
