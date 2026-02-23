import 'package:flutter/material.dart';

class PaginaDos extends StatelessWidget {
  const PaginaDos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Segunda Página'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white, // Corrected for better contrast
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                // Corrected image URL as per requirements
                'https://www.gstatic.com/flutter-onestack-prototype/genui/example_1.jpg',
                height: 200,
                // Removed invalid 'placeholder' argument for Image.network
                // For showing a loading indicator, consider using a FadeInImage or Image.loadingBuilder
                loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                  if (loadingProgress == null) {
                    return child;
                  }
                  return Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green[100]),
              onPressed: () => Navigator.pushNamed(context, '/tercera'),
              child: const Text('Ir a la Tercera Página', style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }
}