
abstract class AiAssistantEvent {}

class SendAiMessageEvent extends AiAssistantEvent {
  final String message;

  SendAiMessageEvent(this.message);
}
