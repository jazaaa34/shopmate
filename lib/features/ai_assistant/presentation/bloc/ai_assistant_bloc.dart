import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_ai_response.dart';
import 'ai_assistant_event.dart';
import 'ai_assistant_state.dart';
import 'package:flutter/foundation.dart';
import '../../../products/domain/usecases/get_products.dart';
import '../../../products/domain/entities/product.dart';

class AiAssistantBloc
    extends Bloc<AiAssistantEvent, AiAssistantState> {
  final GetAiResponse getAiResponse;
  final GetProducts getProducts;
  List<Product>? _cachedProducts;

  AiAssistantBloc({
    required this.getAiResponse,
    required this.getProducts,
  }) : super(AiAssistantInitial()) {
    on<SendAiMessageEvent>(_onSendMessage);
  }


  Future<void> _onSendMessage(SendAiMessageEvent event,
      Emitter<AiAssistantState> emit,) async {
    debugPrint('AI: Message received');

    emit(AiAssistantLoading());

    try {
      List<Product> products;

      if (_cachedProducts == null) {
        debugPrint('AI: Fetching products from DummyJSON');

        products = await getProducts(
          limit: 100,
          skip: 0,
        );

        _cachedProducts = products;

        debugPrint('AI: ${products.length} products fetched and cached');
      } else {
        products = _cachedProducts!;

        debugPrint('AI: Using cached products');
      }

      final productContext = products.map((product) {
        return '''
ID: ${product.id}
Name: ${product.title}
Price: \$${product.price.toStringAsFixed(2)}
Category: ${product.category}
Brand: ${product.brand}
Rating: ${product.rating}
Stock: ${product.stock}
Description: ${product.description}
''';
      }).join('\n');


      final prompt = '''
You are ShopMate, a friendly and helpful shopping assistant.

CUSTOMER MESSAGE:
${event.message}

AVAILABLE PRODUCTS:
$productContext

STRICT RESPONSE RULES:
- Use very simple everyday English.
- Keep the answer short and easy to read.
- Recommend only 1 to 3 products.
- Recommend only products from the available list.
- Respect the customer's budget.
- Never invent product names or prices.
- Do not show product IDs.
- Do not use technical words.
- Do not write long paragraphs.
- Do not repeat the customer's question.
- Do not explain your reasoning in detail.
- If nothing matches, politely say so.

RESPONSE FORMAT:

Start with one friendly sentence.

For each recommended product, use exactly this format:

Product name
Price: [actual price]
Why I recommend it: [one short sentence]

End with one short friendly question, such as:
"Would you like to know more about any of these?"

IMPORTANT:
Your entire response should be short, friendly and conversational.
''';

      debugPrint('AI: Sending products and message to Gemini');

      final response = await getAiResponse(prompt);

      debugPrint('AI: Response received');

      emit(AiAssistantSuccess(response));
    } catch (e, stackTrace) {
      debugPrint('AI ERROR: $e');
      debugPrint('AI STACKTRACE: $stackTrace');

      emit(AiAssistantFailure(e.toString()));
    }
  }
}