import '../models/location_factor.dart';

class LocationService {
  static List<LocationFactor> locations = [

    // STATES
    LocationFactor(name: "Andhra Pradesh", carFactor: 0.20, bikeFactor: 0.085, electricityFactor: 0.75, lpgFactor: 2.95),
    LocationFactor(name: "Arunachal Pradesh", carFactor: 0.18, bikeFactor: 0.08, electricityFactor: 0.45, lpgFactor: 2.90),
    LocationFactor(name: "Assam", carFactor: 0.19, bikeFactor: 0.082, electricityFactor: 0.60, lpgFactor: 2.92),
    LocationFactor(name: "Bihar", carFactor: 0.21, bikeFactor: 0.09, electricityFactor: 0.82, lpgFactor: 2.98),
    LocationFactor(name: "Chhattisgarh", carFactor: 0.20, bikeFactor: 0.085, electricityFactor: 0.88, lpgFactor: 2.97),
    LocationFactor(name: "Goa", carFactor: 0.19, bikeFactor: 0.08, electricityFactor: 0.55, lpgFactor: 2.90),
    LocationFactor(name: "Gujarat", carFactor: 0.20, bikeFactor: 0.088, electricityFactor: 0.75, lpgFactor: 2.92),
    LocationFactor(name: "Haryana", carFactor: 0.21, bikeFactor: 0.09, electricityFactor: 0.80, lpgFactor: 2.98),
    LocationFactor(name: "Himachal Pradesh", carFactor: 0.18, bikeFactor: 0.08, electricityFactor: 0.40, lpgFactor: 2.90),
    LocationFactor(name: "Jharkhand", carFactor: 0.21, bikeFactor: 0.09, electricityFactor: 0.85, lpgFactor: 2.98),
    LocationFactor(name: "Karnataka", carFactor: 0.18, bikeFactor: 0.075, electricityFactor: 0.60, lpgFactor: 2.88),
    LocationFactor(name: "Kerala", carFactor: 0.19, bikeFactor: 0.08, electricityFactor: 0.50, lpgFactor: 2.90),
    LocationFactor(name: "Madhya Pradesh", carFactor: 0.20, bikeFactor: 0.085, electricityFactor: 0.78, lpgFactor: 2.95),
    LocationFactor(name: "Maharashtra", carFactor: 0.20, bikeFactor: 0.085, electricityFactor: 0.78, lpgFactor: 2.95),
    LocationFactor(name: "Manipur", carFactor: 0.18, bikeFactor: 0.08, electricityFactor: 0.50, lpgFactor: 2.90),
    LocationFactor(name: "Meghalaya", carFactor: 0.18, bikeFactor: 0.08, electricityFactor: 0.48, lpgFactor: 2.90),
    LocationFactor(name: "Mizoram", carFactor: 0.18, bikeFactor: 0.08, electricityFactor: 0.45, lpgFactor: 2.90),
    LocationFactor(name: "Nagaland", carFactor: 0.18, bikeFactor: 0.08, electricityFactor: 0.50, lpgFactor: 2.90),
    LocationFactor(name: "Odisha", carFactor: 0.20, bikeFactor: 0.085, electricityFactor: 0.82, lpgFactor: 2.95),
    LocationFactor(name: "Punjab", carFactor: 0.21, bikeFactor: 0.09, electricityFactor: 0.80, lpgFactor: 2.98),
    LocationFactor(name: "Rajasthan", carFactor: 0.20, bikeFactor: 0.085, electricityFactor: 0.77, lpgFactor: 2.95),
    LocationFactor(name: "Sikkim", carFactor: 0.18, bikeFactor: 0.08, electricityFactor: 0.35, lpgFactor: 2.88),
    LocationFactor(name: "Tamil Nadu", carFactor: 0.19, bikeFactor: 0.08, electricityFactor: 0.65, lpgFactor: 2.90),
    LocationFactor(name: "Telangana", carFactor: 0.20, bikeFactor: 0.085, electricityFactor: 0.75, lpgFactor: 2.95),
    LocationFactor(name: "Tripura", carFactor: 0.18, bikeFactor: 0.08, electricityFactor: 0.55, lpgFactor: 2.90),
    LocationFactor(name: "Uttar Pradesh", carFactor: 0.21, bikeFactor: 0.09, electricityFactor: 0.85, lpgFactor: 2.98),
    LocationFactor(name: "Uttarakhand", carFactor: 0.19, bikeFactor: 0.08, electricityFactor: 0.50, lpgFactor: 2.90),
    LocationFactor(name: "West Bengal", carFactor: 0.20, bikeFactor: 0.085, electricityFactor: 0.80, lpgFactor: 2.95),

    // UNION TERRITORIES
    LocationFactor(name: "Andaman & Nicobar", carFactor: 0.19, bikeFactor: 0.08, electricityFactor: 0.70, lpgFactor: 2.90),
    LocationFactor(name: "Chandigarh", carFactor: 0.21, bikeFactor: 0.09, electricityFactor: 0.75, lpgFactor: 2.98),
    LocationFactor(name: "Dadra & Nagar Haveli and Daman & Diu", carFactor: 0.20, bikeFactor: 0.085, electricityFactor: 0.75, lpgFactor: 2.95),
    LocationFactor(name: "Delhi", carFactor: 0.21, bikeFactor: 0.09, electricityFactor: 0.82, lpgFactor: 2.98),
    LocationFactor(name: "Jammu & Kashmir", carFactor: 0.19, bikeFactor: 0.08, electricityFactor: 0.55, lpgFactor: 2.90),
    LocationFactor(name: "Ladakh", carFactor: 0.18, bikeFactor: 0.075, electricityFactor: 0.40, lpgFactor: 2.88),
    LocationFactor(name: "Lakshadweep", carFactor: 0.18, bikeFactor: 0.075, electricityFactor: 0.60, lpgFactor: 2.88),
    LocationFactor(name: "Puducherry", carFactor: 0.19, bikeFactor: 0.08, electricityFactor: 0.65, lpgFactor: 2.90),
  ];
}