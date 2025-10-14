import 'package:quote_generator/Data/model/quote_model.dart';
import 'package:quote_generator/Data/repositoryImp/quote_repo_impl.dart';


class GetQuoteUseCase {

  final QuoteRepository repository;

  GetQuoteUseCase({required this.repository});

  Future<Quote> call() async {
    return await repository.fetchQuotes();
  }
}