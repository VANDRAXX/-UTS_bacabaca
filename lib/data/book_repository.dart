import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/book.dart';

class BookRepository {
  Future<List<Book>> fetchBooks() async {
    final jsonString = await rootBundle.loadString('assets/data/books.json');
    final List data = json.decode(jsonString);
    return data.map((e) => Book.fromJson(e)).toList();
  }
}