class UserModel {
  final String name;
  final String jobTitle;
  final String company;
  final String email;
  final String phoneNumber;
  final String companyWebsite;
  final String qrCode;

  UserModel({
    required this.name,
    required this.jobTitle,
    required this.company,
    required this.email,
    required this.phoneNumber,
    required this.companyWebsite,
    required this.qrCode,
  });

  UserModel.empty()
      : name = '',
        jobTitle = '',
        company = '',
        email = '',
        phoneNumber = '',
        companyWebsite = '',
        qrCode = '';

  UserModel copyWith({
    String? name,
    String? jobTitle,
    String? company,
    String? email,
    String? phoneNumber,
    String? companyWebsite,
    String? qrCode,
  }) {
    return UserModel(
      name: name ?? this.name,
      jobTitle: jobTitle ?? this.jobTitle,
      company: company ?? this.company,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      companyWebsite: companyWebsite ?? this.companyWebsite,
      qrCode: qrCode ?? this.qrCode,
    );
  }
}