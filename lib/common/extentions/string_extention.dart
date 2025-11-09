extension AppStrings on String {
  String short({int length = 25}) {
    if (this.length <= length) {
      return this;
    }

    return '${this.substring(0, length)}...';
  }

  String elegent() {
    if (this.isEmpty) {
      return this;
    }

    final unwantedChars = RegExp(r'[_\-+=@#!$%^&]');

    String cleanedString = this.replaceAll(unwantedChars, ' ');

    return cleanedString
        .split(' ')
        .map((word) {
          if (word.isEmpty) {
            return word;
          }
          return '${word[0].toUpperCase()}${word.substring(1)}';
        })
        .join(' ');
  }
}
