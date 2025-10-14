import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quote_generator/Presentation/providers/quote_providers.dart';

class QuotesPage extends ConsumerWidget {

  const QuotesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncQuote = ref.watch(quoteStateProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(
            'Quote generator using Riverpod',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          ),
        ),
      body: Center(
        child: asyncQuote.when(
            data: (quote) => Text(
              quote.content,
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            loading: () => const CircularProgressIndicator(),
            error: (error, stackTrace) => Text(
              error.toString(),
            ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            ref.refresh(quoteStateProvider);//refresh the data when the button is pressed
          },
          child: const Icon(Icons.refresh),
      ),
    );
  }
}