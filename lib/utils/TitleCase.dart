
extension StringExtension on String {
  String capitalized() {
    return "${this[0].toUpperCase()}${this.substring(1).toLowerCase()}";
  }
}
// extension StringExtension on String {
//   String get tocapitalizedd => length > 0 ?'${this[0].toUpperCase()}${substring(1).toLowerCase()}':'';
//   String get toTitleCase => replaceAll(RegExp(' +'), ' ').split(' ').map((str) => str.tocapitalizedd).join(' ');
// }