class AppConstants {
  // غيّر هذا الرابط بعد نشر الـ Backend (Node/NestJS) المتصل بـ Neon Postgres
  static const String baseUrl = "https://api.yourdomain.com/api/v1";
  static const String socketUrl = "https://api.yourdomain.com";

  static const List<String> egyptGovernorates = [
    "القاهرة", "الجيزة", "الإسكندرية", "الدقهلية", "الشرقية",
    "المنوفية", "القليوبية", "البحيرة", "الغربية", "بورسعيد",
    "دمياط", "الإسماعيلية", "السويس", "كفر الشيخ", "الفيوم",
    "بني سويف", "المنيا", "أسيوط", "سوهاج", "قنا",
    "الأقصر", "أسوان", "البحر الأحمر", "الوادي الجديد",
    "مطروح", "شمال سيناء", "جنوب سيناء"
  ];

  static const int otpLength = 4;
}

enum OrderType { ride, parcel, market }

enum OrderStatus {
  pending,
  bidding,
  accepted,
  driverArriving,
  inProgress,
  completed,
  cancelled
}
