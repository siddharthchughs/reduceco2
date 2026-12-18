import 'package:equatable/equatable.dart';

abstract interface class Failures extends Equatable {
  const Failures(this.message);
  final String message;

  @override
  List<Object> get props => [];

  @override
  String toString() => '${runtimeType.toString()}:$message';
}

class ServerFailure extends Failures {
  const ServerFailure({required message}) : super("Server Failure: $message");
}

class NetworkFailure extends Failures {
  const NetworkFailure({required message}) : super("Network Failure: $message");
}

class AuthenticationFailure extends Failures {
  const AuthenticationFailure({required message})
    : super("Authentication Failure: $message");
}

class PermissionFailure extends Failures {
  const PermissionFailure({required message})
    : super("Permission Failure: $message");
}

class NotFoundFailure extends Failures {
  const NotFoundFailure({required message}) : super("Not Found: $message");
}

class ConnectionFailure extends Failures {
  const ConnectionFailure({required message})
    : super("Connection Failure: $message");
}

class UnknownFailure extends Failures {
  const UnknownFailure({required message}) : super("Unknown Failure: $message");
}
