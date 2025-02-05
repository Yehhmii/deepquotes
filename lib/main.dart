import 'package:flutter/material.dart';
import 'quote.dart';
import 'quote_card.dart';

void main() {
  runApp(MaterialApp(
    home: Quotes(),
  ));
}

class Quotes extends StatefulWidget {
  const Quotes({super.key});

  @override
  State<Quotes> createState() => _QuotesState();
}

class _QuotesState extends State<Quotes> {

  List<Quote> quotes = [
    Quote(text: "Be yourself; everyone else is already taken", author: "Oscar Wilde"),
    Quote(text: "I have nothing to prove except my dreams", author: "Yehhmii"),
    Quote(text: "The truth is rarely pure and never simple", author: "Oscar Wilde")
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[200],
      appBar: AppBar(
        title: Text('Deep Quotes',
        style: TextStyle(
          color: Colors.blueGrey[200],
        ),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 61, 40, 40),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: quotes.map((quote) => QuoteCard(
          quote: quote,
          delete: () {
            setState(() {
              quotes.remove(quote);
            });
          }
        )).toList(),
      ),
    );
  }
}

