class AIRecommendationService {

  static Map<String, String> generateRecommendation({
    required double totalEmission,
    required double carEmission,
    required double bikeEmission,
    required double electricityEmission,
    required double lpgEmission,
  }) {

    Map<String, double> categories = {
      "Car": carEmission,
      "Bike": bikeEmission,
      "Electricity": electricityEmission,
      "LPG": lpgEmission,
    };

    String highestCategory =
        categories.entries.reduce((a, b) => a.value > b.value ? a : b).key;

    String recommendation = "";
    String priority = "";

    if (totalEmission < 150) {
      recommendation =
      "Excellent performance. Maintain sustainable lifestyle and consider solar adoption.";
      priority = "Low";
    } else if (totalEmission < 300) {
      recommendation =
      "Moderate emission level. Focus on reducing your highest emission source.";
      priority = "Medium";
    } else {
      recommendation =
      "High carbon footprint detected. Immediate lifestyle optimization required.";
      priority = "High";
    }

    String categoryAdvice = "";

    switch (highestCategory) {
      case "Car":
        categoryAdvice =
        "Reduce private vehicle usage. Consider carpooling or EV transition.";
        break;
      case "Bike":
        categoryAdvice =
        "Optimize short-distance travel. Try cycling or public transport.";
        break;
      case "Electricity":
        categoryAdvice =
        "Switch to LED lighting and energy-efficient appliances.";
        break;
      case "LPG":
        categoryAdvice =
        "Improve cooking efficiency and consider induction alternatives.";
        break;
    }

    return {
      "priority": priority,
      "mainAdvice": recommendation,
      "categoryAdvice": categoryAdvice,
      "highestSource": highestCategory,
    };
  }
}