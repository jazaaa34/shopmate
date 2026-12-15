
import '../repositories/ai_assistant_repository.dart';

class GetAiResponse {
  final AiAssistantRepository repository;

  GetAiResponse(this.repository);

  Future<String> call(String prompt) {
    return repository.generateResponse(prompt);
  }
}
