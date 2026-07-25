import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  final String title;
  final String decs;
  final IconData icon;

  const DetailPage({
    super.key,
    required this.title,
    required this.decs,
    required this.icon,
  });

  @override
  State<DetailPage> createState() => DetailPageState();
}

class DetailPageState extends State<DetailPage> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              widget.icon,
              size: 60,
              color: Colors.green,
            ),
            const SizedBox(height: 16),
            Text(
              widget.decs,
              style: const TextStyle(fontSize: 16),
            ),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isFavorite ? Colors.green : Colors.blue,
                ),
                onPressed: () {
                  setState(() {
                    isFavorite = !isFavorite;
                  });
                },
                child: Text(
                  isFavorite ? 'Добавлено в избранное' : 'Добавить в избранное',
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
            SizedBox(height: 16,),
            TextButton(onPressed: (){
              Navigator.popUntil(context, (route) => route.isFirst);
            }, child: Text('Назад в коталог'))
          ],
        ),
      ),
    );
  }
}