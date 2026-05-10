import 'package:bachat_app/core/error/app_exception.dart';
import 'package:bachat_app/core/error/failure.dart';
import 'package:bachat_app/core/error/result.dart';
import 'package:dio/dio.dart';

abstract class BaseRepository {
  Future<Result<T>> guard<T>(Future<T> Function() request) async {
    try {
      return Success(await request());
    } on NetworkException catch (exception) {
      return Error(
        NetworkFailure(message: exception.message, code: exception.code),
      );
    } on ServerException catch (exception) {
      return Error(
        ServerFailure(message: exception.message, code: exception.code),
      );
    } on DioException catch (exception) {
      return Error(
        ServerFailure(
          message:
              exception.response?.statusMessage ??
              exception.message ??
              'Request failed',
          code: exception.response?.statusCode?.toString(),
        ),
      );
    } catch (exception) {
      return Error(UnknownFailure(message: exception.toString()));
    }
  }
}
