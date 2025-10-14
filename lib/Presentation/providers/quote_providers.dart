import 'package:quote_generator/Data/model/quote_model.dart';
import 'package:quote_generator/Data/repositoryImp/quote_repo_impl.dart';
import 'package:quote_generator/Domain/usecases/quote_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quote_generator/Data/repositoryImp/quote_repo_impl.dart';

import '../../Data/source/quotes_source.dart';

//quote data source provider
final quoteRemoteSourceProvider = Provider((ref) => QuoteRemoteSource());

//quote repository provider
final quoteRepositoryProvider = Provider((ref) => QuoteRepositoryImpl(ref.read(quoteRemoteSourceProvider)));

//quote use case provider
final quoteUseCaseProvider = Provider((ref) => GetQuoteUseCase(repository: ref.read(quoteRepositoryProvider)));

//async state provider
final quoteStateProvider = FutureProvider<Quote>((ref) async {
  final useCase = ref.read(quoteUseCaseProvider);
  return await useCase();
});