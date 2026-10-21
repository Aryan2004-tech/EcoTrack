class BadgeService {

  static Map<String, dynamic> getBadge(double emission) {

    if (emission <= 120) {
      return {
        "title": "Eco Champion",
        "icon": "🌍",
        "color": "green",
        "message": "Excellent! Your carbon footprint is very low."
      };
    }

    else if (emission <= 200) {
      return {
        "title": "Green Warrior",
        "icon": "🥈",
        "color": "lightGreen",
        "message": "Good job! You are environmentally responsible."
      };
    }

    else if (emission <= 300) {
      return {
        "title": "Eco Learner",
        "icon": "🥉",
        "color": "orange",
        "message": "You can improve your sustainability."
      };
    }

    else {
      return {
        "title": "High Emitter",
        "icon": "⚠",
        "color": "red",
        "message": "Your emissions are high. Take action now."
      };
    }

  }

}