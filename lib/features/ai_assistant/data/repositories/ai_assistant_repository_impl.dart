
import '../../domain/repositories/ai_assistant_repository.dart';
import '../datasources/gemini_remote_data_source.dart';

class AiAssistantRepositoryImpl implements AiAssistantRepository {
  final GeminiRemoteDataSource remoteDataSource;

  AiAssistantRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<String> generateResponse(String prompt) {
    return remoteDataSource.generateResponse(prompt);
  }
}
