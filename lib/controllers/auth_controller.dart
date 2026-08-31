import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final RxBool isLoggedIn = false.obs;
  final RxnString token = RxnString();

  final String secretKey = 'rapadura';

  void login(String username) {
    final jwt = JWT({"nome": username}, issuer: 'pokedex-middleware');
    token.value = jwt.sign(SecretKey(secretKey));
    isLoggedIn.value = true;
  }

  void logout() {
    token.value = null;
    isLoggedIn.value = false;
  }
}
