/// A text-to-speech engine: the browser's on the web, the device's elsewhere.
abstract class Speaker {
  /// Language tags of the voices available, such as `gu-IN` or `en_GB`.
  Future<List<String>> languages();

  /// Says [text] with a voice for [language], one of [languages].
  Future<void> speak(String text, String language);

  Future<void> stop();
}
