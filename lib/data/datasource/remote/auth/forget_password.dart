import 'package:dartz/dartz.dart';
import '../../../../core/network/error_model.dart';
import '../../../../core/services/firebase_service.dart';

class ForgetPassword {
  Future<Either<ErrorModel, void>> call({required String email}) async =>
      await FirebaseService().forgetPassword(email: email);
}
