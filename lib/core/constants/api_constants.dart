class ApiConstants {
  static const baseUrl = 'https://dummyjson.com';
  static const products = '/products';
  static const categories = '/products/categories';
  static String search(String q) => '/products/search?q=$q';
  static String byCategory(String name) => '/products/category/$name';
}