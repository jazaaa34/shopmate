abstract class AiAssistantState {}

class AiAssistantInitial extends AiAssistantState {}

class AiAssistantLoading extends AiAssistantState {}

class AiAssistantSuccess extends AiAssistantState {
  final String response;

  AiAssistantSuccess(this.response);
}

class AiAssistantFailure extends AiAssistantState {
  final String message;

  AiAssistantFailure(this.message);
}