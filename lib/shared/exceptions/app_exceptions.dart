/// Custom exception classes for the Resume Builder application
abstract class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;
  
  const AppException(this.message, {this.code, this.originalError});
  
  @override
  String toString() => 'AppException: $message';
}

/// Exception thrown when database operations fail
class DatabaseException extends AppException {
  const DatabaseException(String message, {String? code, dynamic originalError})
      : super(message, code: code, originalError: originalError);
  
  @override
  String toString() => 'DatabaseException: $message';
}

/// Exception thrown when file storage operations fail
class FileStorageException extends AppException {
  const FileStorageException(String message, {String? code, dynamic originalError})
      : super(message, code: code, originalError: originalError);
  
  @override
  String toString() => 'FileStorageException: $message';
}

/// Exception thrown when validation fails
class ValidationException extends AppException {
  final Map<String, List<String>> validationErrors;
  
  const ValidationException(String message, this.validationErrors)
      : super(message);
  
  @override
  String toString() => 'ValidationException: $message - Errors: $validationErrors';
}

/// Exception thrown when a resource is not found
class NotFoundException extends AppException {
  const NotFoundException(String message, {String? code, dynamic originalError})
      : super(message, code: code, originalError: originalError);
  
  @override
  String toString() => 'NotFoundException: $message';
}

/// Exception thrown when a duplicate resource is created
class DuplicateException extends AppException {
  const DuplicateException(String message, {String? code, dynamic originalError})
      : super(message, code: code, originalError: originalError);
  
  @override
  String toString() => 'DuplicateException: $message';
}