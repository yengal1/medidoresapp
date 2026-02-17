import 'dart:io'; // <--- Importante para manejar archivos
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart'
    as http; // <--- Cambiado para que funcione el envío

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Medidores Papás',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const ListaApartamentos(),
    );
  }
}

class ListaApartamentos extends StatefulWidget {
  const ListaApartamentos({super.key});

  @override
  State<ListaApartamentos> createState() => _ListaApartamentosState();
}

class _ListaApartamentosState extends State<ListaApartamentos> {
  XFile? _imageFile;
  final ImagePicker _picker = ImagePicker();
  String _resultado =
      "Seleccione una imagen del medidor"; // Para mostrar el 02012

  // --- ESTA ES LA FUNCIÓN QUE ENVÍA A PYTHON ---
  Future<void> _enviarAPython(XFile image) async {
    setState(() {
      _resultado = "Procesando con Python...";
    });

    try {
      // AQUÍ PEGARÁS TU URL DE NGROK CUANDO LA TENGAS
      var url = Uri.parse(
        'https://claretha-nonradiating-johana.ngrok-free.dev/predict',
      );

      var request = http.MultipartRequest('POST', url);
      request.files.add(await http.MultipartFile.fromPath('file', image.path));

      var response = await request.send();

      if (response.statusCode == 200) {
        var resBody = await response.stream.bytesToString();
        setState(() {
          _resultado = "Lectura: $resBody"; // Aquí saldrá el número del medidor
        });
      } else {
        setState(() {
          _resultado = "Error en el servidor: ${response.statusCode}";
        });
      }
    } catch (e) {
      setState(() {
        _resultado = "Error de conexión. ¿Encendiste ngrok?";
      });
    }
  }

  Future<void> _seleccionarImagen() async {
    final XFile? selectedImage = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (selectedImage != null) {
      setState(() {
        _imageFile = selectedImage;
      });

      // Llamamos automáticamente a Python al seleccionar la foto
      _enviarAPython(selectedImage);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lectura de Medidores'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_imageFile != null)
              Image.file(
                // Cambiado a Image.file para que funcione en móvil/emulador
                File(_imageFile!.path),
                height: 300,
                width: 300,
                fit: BoxFit.cover,
              )
            else
              const Icon(Icons.image, size: 100, color: Colors.grey),

            const SizedBox(height: 20),

            // Texto que muestra el resultado del medidor
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                _resultado,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _seleccionarImagen,
        label: const Text('Seleccionar Imagen'),
        icon: const Icon(Icons.photo_library),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
