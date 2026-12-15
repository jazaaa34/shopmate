class CurrencyHelper {
  static const double usdToInrRate = 90.0;

  static double convertToInr(double usdPrice) {
    return usdPrice * usdToInrRate;
  }

  static String formatPrice(double usdPrice) {
    final inrPrice = convertToInr(usdPrice);
    return '₹${inrPrice.toStringAsFixed(2)}';
  }
}