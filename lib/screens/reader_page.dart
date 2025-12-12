import 'package:flutter/material.dart';

import '../models/book.dart';

class ReaderPage extends StatefulWidget {
  const ReaderPage({super.key, required this.book});

  final Book book;

  @override
  State<ReaderPage> createState() => _ReaderPageState();
}

class _ReaderPageState extends State<ReaderPage> {
  double _fontSize = 16;

  void _increaseFont() {
    setState(() {
      _fontSize = (_fontSize + 2).clamp(14, 28);
    });
  }

  void _decreaseFont() {
    setState(() {
      _fontSize = (_fontSize - 2).clamp(14, 28);
    });
  }

  @override
  Widget build(BuildContext context) {
    const dummyText =
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed tincidunt aliquam erat, vitae facilisis '
        'quam vulputate eget. Vivamus ac arcu vel neque laoreet cursus. Praesent in sapien massa. Integer sed '
        'tristique sapien. Cras vel eros non elit feugiat auctor. Vestibulum et libero sit amet tortor efficitur '
        'lobortis. Morbi eu neque eget libero aliquam ultrices. Phasellus a neque sodales, tempor mi ut, pharetra '
        'sapien.\n\n'
        'Suspendisse potenti. Vivamus lacus augue, viverra sit amet semper et, fringilla vitae sapien. Phasellus '
        'finibus massa a neque suscipit, et suscipit ex mollis. Donec ac est blandit, malesuada mauris sed, '
        'consequat eros. In tincidunt lectus vel venenatis sodales. Duis consequat vulputate erat, sed fermentum '
        'tellus tincidunt vel. Pellentesque vitae finibus enim. Phasellus non sem nec libero iaculis congue eu eget '
        'odio. Integer porta eleifend neque id facilisis.';

    return Scaffold(
      backgroundColor: const Color(0xFF0A1424),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          widget.book.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_4_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF132037), Color(0xFF0A1424)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mode membaca nyaman',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Text(
                  '${widget.book.category} • ${widget.book.pages} halaman',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.blueGrey[200]),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(22),
              child: Text(
                dummyText,
                style: TextStyle(
                  fontSize: _fontSize,
                  height: 1.85,
                  color: Colors.blueGrey[50],
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF0F1B2E),
              border: Border(
                top: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ukuran teks',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Sesuaikan kenyamanan baca',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.blueGrey[200]),
                    ),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: _decreaseFont,
                      icon: const Icon(Icons.remove),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.08),
                        shape: const CircleBorder(),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        _fontSize.toStringAsFixed(0),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    IconButton(
                      onPressed: _increaseFont,
                      icon: const Icon(Icons.add),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.08),
                        shape: const CircleBorder(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
