extension StringExtension on String {
  String get hardcoded => this;

  String threeDots(int maxLength) {
    return length > maxLength ? '${substring(0, maxLength)}...' : this;
  }

  String capitalizeFirst() {
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  String capitalizeFirstOfEach() {
    return trim().split(' ').map((str) => str.capitalizeFirst()).join(' ');
  }
}
