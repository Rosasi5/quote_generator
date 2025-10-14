import 'package:quote_generator/Data/source/quotes_source.dart';

import '../model/quote_model.dart';

abstract class QuoteRepository { //repository interface
  Future<Quote> fetchQuotes();
}

class QuoteRepositoryImpl implements QuoteRepository {
  final QuoteRemoteSource remoteSource;

  QuoteRepositoryImpl(this.remoteSource);

  @override
  Future<Quote> fetchQuotes() async {
    return await remoteSource.fetchQuotes();
  }
}
