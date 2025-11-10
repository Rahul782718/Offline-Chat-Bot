// lib/chatbot/chatbot_data.dart

class ChatData {
  /// Basic predefined responses
  static final Map<String, String> responses = {
    "hello": "Hi there! How can I help you today?",
    "hi": "Hey! Nice to see you again.",
    "what is your name": "I’m your personal Flutter AI assistant.",
    "who created you": "I was coded by Rahul Kumar using Flutter.",
    "how are you": "I’m doing great — always ready to chat with you.",
    "time": "The current time is ${DateTime.now().toLocal()}",
    "bye": "Goodbye! Have a great day ahead!",
    "what is flutter": "Flutter is Google’s UI toolkit for building natively compiled apps from a single codebase.",
    "tell me a joke": "Why did the developer go broke? Because he used up all his cache!",
    "thank you": "You’re most welcome!",
    "good morning": "Good morning! Hope your day starts with positivity!",
    "good night": "Good night! Sleep well and dream in Dart.",
    "what can you do": "I can answer basic questions and chat with you offline!"
  };

  /// Function to get the best matching response
  static String getResponse(String userInput) {
    final input = userInput.toLowerCase().trim();

    // Find exact or partial match
    for (final key in responses.keys) {
      if (input.contains(key)) {
        final reply = responses[key];
        // Special case: dynamic time handling
        if (key == "time") {
          return "The current time is ${DateTime.now().toLocal()}";
        }
        return reply!;
      }
    }

    // Default fallback
    return "Sorry, I didn’t quite understand that. Could you rephrase?";
  }
}
