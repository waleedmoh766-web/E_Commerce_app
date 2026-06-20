class ApiEndpoints {
  static const String baseUrl = 'https://fakestoreapi.com/';
  static const String users = '/users';
  static const String products = '/products';
  static const String categories = '/products/categories';
  static const String catProducts = '/category';
  static const String carts = '/carts';

  static String singleProduct(int id) => '/products/$id';
  static String singleCart(int id) => '/carts/$id';
  static String userCarts(int userId) => '/carts/user/$userId';
  static String singleUser(int id) => '/users/$id';
}
