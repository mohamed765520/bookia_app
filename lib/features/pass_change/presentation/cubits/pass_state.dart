class PassState {}

class PassInitial extends PassState {}

class PassLoading extends PassState {}

class PassSuccess extends PassState {}
class PassFailure extends PassState {
  final String errorMessage;

  PassFailure(this.errorMessage);
}


