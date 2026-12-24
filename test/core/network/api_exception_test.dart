import 'package:dio/dio.dart';
import 'package:fitness_pro/core/network/api_exception.dart';
import 'package:flutter_test/flutter_test.dart';

DioException _badResponse(int status, [Object? data]) {
  final options = RequestOptions(path: '/x');
  return DioException(
    requestOptions: options,
    type: DioExceptionType.badResponse,
    response: Response<Object?>(
      requestOptions: options,
      statusCode: status,
      data: data,
    ),
  );
}

void main() {
  group('ApiException.fromDio', () {
    test('timeouts become a connection message', () {
      final e = ApiException.fromDio(DioException(
        requestOptions: RequestOptions(path: '/x'),
        type: DioExceptionType.receiveTimeout,
      ));
      expect(e.message, contains('timed out'));
    });

    test('statusMessages overrides the default text', () {
      final e = ApiException.fromDio(
        _badResponse(401),
        statusMessages: const {401: 'Invalid username or password.'},
      );
      expect(e.message, 'Invalid username or password.');
    });

    test('codeMessages picks the text by the server error code', () {
      final e = ApiException.fromDio(
        _badResponse(403, {'code': 'ACCOUNT_PENDING', 'message': 'raw'}),
        statusMessages: const {403: 'by status'},
        codeMessages: const {'ACCOUNT_PENDING': 'Waiting for approval'},
      );
      expect(e.message, 'Waiting for approval');
    });

    test('an unknown code falls back to the status rules', () {
      final e = ApiException.fromDio(
        _badResponse(403, {'code': 'SOMETHING_ELSE'}),
        codeMessages: const {'ACCOUNT_PENDING': 'Waiting for approval'},
      );
      expect(e.message, 'Access denied.');
    });

    test('uses the server message for other status codes', () {
      final e = ApiException.fromDio(
          _badResponse(400, {'message': 'Username taken'}));
      expect(e.message, 'Username taken');
    });

    test('joins bean-validation errors ({"field": "problem"}) into one message',
        () {
      final e = ApiException.fromDio(_badResponse(400, {
        'amount': 'Amount must be greater than zero',
        'months': 'must be greater than or equal to 1',
      }));
      expect(e.message,
          'Amount must be greater than zero\nmust be greater than or equal to 1');
    });

    test('falls back to the status code when the body has no message', () {
      final e = ApiException.fromDio(_badResponse(400, 'plain text'));
      expect(e.message, 'Request failed with status: 400');
    });
  });

  test('messageOf hides non-API errors behind a generic message', () {
    expect(ApiException.messageOf(const ApiException('boom')), 'boom');
    expect(ApiException.messageOf(StateError('internal')),
        'Something went wrong. Please try again.');
  });
}
