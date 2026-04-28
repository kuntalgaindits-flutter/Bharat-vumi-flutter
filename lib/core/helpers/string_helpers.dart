class StringHelpers {
  static String truncate(String str, int limit) {
    if (str.length > limit) {
      return "${str.substring(0, limit - 3)}...";
    }

    return str;
  }

  static String naString(String? str, {String placeholder = "NA"}) {
    return str ?? placeholder;
  }
}
