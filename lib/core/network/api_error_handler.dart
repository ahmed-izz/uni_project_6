import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class ApiErrorHandler {
  ApiErrorHandler._();

static ApiException handle(dynamic error) {
    if (error is ApiException) return error;

    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return const ApiException(
            'انتهت مهلة الاتصال بالخادم، يرجى المحاولة مرة أخرى.',
          );
        case DioExceptionType.connectionError:
          return const ApiException(
            'تعذر الاتصال بالخادم، تحقق من اتصالك بالإنترنت.',
          );
        case DioExceptionType.cancel:
          return const ApiException('تم إلغاء الطلب.');
        case DioExceptionType.badCertificate:
          return const ApiException('شهادة الأمان غير صالحة.');
        case DioExceptionType.badResponse:
          return _parseBadResponse(error.response);
        case DioExceptionType.unknown:
        default:
          return const ApiException('حدث خطأ غير متوقع أثناء الاتصال بالشبكة.');
      }
    }

    return ApiException(error?.toString() ?? 'حدث خطأ غير متوقع.');
  }

  static ApiException _parseBadResponse(Response<dynamic>? response) {
    final statusCode = response?.statusCode;
    final data = response?.data;

    if (data is Map<String, dynamic>) {
      // تفكيك أخطاء التحقق في ASP.NET Core HttpValidationProblemDetails
      final errors = data['errors'];
      if (errors is Map<String, dynamic> && errors.isNotEmpty) {
        final messages = <String>[];
        for (final entry in errors.entries) {
          final value = entry.value;
          if (value is List) {
            for (final item in value) {
              messages.add(item.toString());
            }
          } else if (value != null) {
            messages.add(value.toString());
          }
        }
        if (messages.isNotEmpty) {
          return ApiException(messages.join('\n'), statusCode: statusCode);
        }
      }

      // تفكيك ProblemDetails القياسية (detail / title / message)
      final detail = data['detail']?.toString();
      if (detail != null && detail.trim().isNotEmpty) {
        return ApiException(detail, statusCode: statusCode);
      }

      final message = data['message']?.toString();
      if (message != null && message.trim().isNotEmpty) {
        return ApiException(message, statusCode: statusCode);
      }

      final title = data['title']?.toString();
      if (title != null && title.trim().isNotEmpty) {
        return ApiException(title, statusCode: statusCode);
      }
    }

    if (data is String && data.trim().isNotEmpty) {
      return ApiException(data, statusCode: statusCode);
    }

    return ApiException(_defaultMessageForStatus(statusCode), statusCode: statusCode);
  }

  static String _defaultMessageForStatus(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'البيانات المرسلة غير صالحة.';
      case 401:
        return 'غير مصرح لك بالوصول، يرجى تسجيل الدخول مجدداً.';
      case 403:
        return 'ليس لديك صلاحية لتنفيذ هذا الإجراء.';
      case 404:
        return 'العنصر المطلوب غير موجود.';
      case 409:
        return 'يوجد تعارض في البيانات المدخلة.';
      case 500:
      case 502:
      case 503:
        return 'خطأ داخلي في الخادم، حاول لاحقاً.';
      default:
        return 'فشل الطلب (رمز الحالة: ${statusCode ?? 'غير معروف'}).';
    }
  }
}