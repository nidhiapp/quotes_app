import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/quotes_provider.dart';

class QuotesScreen extends StatefulWidget {
  const QuotesScreen({super.key});

  @override
  State<QuotesScreen> createState() => _QuotesScreenState();
}

class _QuotesScreenState extends State<QuotesScreen> {

  @override

void initState() {
  super.initState();

  WidgetsBinding.instance.addPostFrameCallback((_) {
    context.read<QuotesProvider>().fetchQuotes();
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Quotes")),
      body: Consumer<QuotesProvider>(
        builder: (context, provider, _) {

          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.quote.isEmpty) {
            return const Center(child: Text("No Quotes Found"));
          }

          return ListView.builder(
            itemCount: provider.quote.length,
            itemBuilder: (context, index) {
              final quote = provider.quote[index];

              return ListTile(
                title: Text(quote.quote),
                subtitle: Text("- ${quote.author}"),
              );
            },
          );
        },
      ),
    );
  }
}