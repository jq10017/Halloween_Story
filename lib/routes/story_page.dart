import 'dart:async';
import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class StoryPage extends StatefulWidget {
  const StoryPage({super.key});

  @override
  State<StoryPage> createState() => _StoryPageState();
}

class _StoryPageState extends State<StoryPage> {
  final _rand = Random();
  final _sfxTrap = AudioPlayer();
  final _sfxClap = AudioPlayer(); 

  final List<_Item> _items = [
    _Item('👻', ItemType.trap),
    _Item('🦇', ItemType.normal),
    _Item('🕷️', ItemType.trap),
    _Item('🎃', ItemType.winner),
    _Item('🧙‍♀️', ItemType.normal),
  ];

  late List<Offset> _pos;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pos = List.generate(_items.length, (_) => _randomPos());
    _timer = Timer.periodic(const Duration(seconds: 2), (_) {
      setState(() {
        _pos = List.generate(_items.length, (_) => _randomPos());
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _sfxTrap.dispose();
    _sfxClap.dispose();
    super.dispose();
  }

  Offset _randomPos() {
    final x = 0.05 + _rand.nextDouble() * 0.9;
    final y = 0.1 + _rand.nextDouble() * 0.7;
    return Offset(x, y);
  }

  Future<void> _onTap(_Item it) async {
    if (it.type == ItemType.winner) {
      await _sfxClap.play(AssetSource('audio/clapping.mp3')); 
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('🎉 You Found It! 🎃')),
      );
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) Navigator.pushNamed(context, '/end');
    } else if (it.type == ItemType.trap) {
      await _sfxTrap.play(AssetSource('audio/jumpscare.mp3'));
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('💥 Trap! That’s a ${it.emoji}')));
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Nope! That’s a ${it.emoji}')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final w = c.maxWidth;
      final h = c.maxHeight;

      return Scaffold(
        appBar: AppBar(title: const Text("Find the 🎃")),
        body: Stack(
          children: [
            for (int i = 0; i < _items.length; i++)
              AnimatedPositioned(
                duration: Duration(milliseconds: 700 + _rand.nextInt(800)),
                curve: Curves.easeInOut,
                left: _pos[i].dx * w,
                top: _pos[i].dy * h,
                child: GestureDetector(
                  onTap: () => _onTap(_items[i]),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white10,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Text(
                      _items[i].emoji,
                      style: const TextStyle(fontSize: 40),
                    ),
                  ),
                ),
              ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 24,
              child: Center(
                child: Text(
                  "Tap the 🎃 pumpkin to win. Watch out for traps!",
                  style: TextStyle(
                    color: Colors.orange.shade200,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

enum ItemType { normal, trap, winner }

class _Item {
  final String emoji;
  final ItemType type;
  _Item(this.emoji, this.type);
}