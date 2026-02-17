
# Blueprint: Medidor de Papás App

## Visión General

Esta aplicación de Flutter está diseñada para simplificar el proceso de lectura de medidores de servicios públicos. Permite a los usuarios seleccionar un apartamento de una lista, tomar o seleccionar una foto del medidor correspondiente y, eventualmente, enviar esta imagen a un backend para su procesamiento y registro.

## Características y Diseño

### Estructura del Proyecto
- **Entry Point**: `lib/main.dart`
- **Dependencias Clave**:
  - `flutter/material`: Para los componentes de la interfaz de usuario de Material Design.
  - `image_picker`: Para acceder a la cámara y la galería del dispositivo.

### Diseño de la Interfaz (UI)
- **Tema**: Se utiliza un `ThemeData` básico con `Colors.blue` como color primario y el estilo de Material 3 (`useMaterial3: true`).
- **Pantalla Principal (`ListaApartamentos`)**:
  - **AppBar**: Una barra de aplicación con el título "Lectura de Medidores".
  - **Cuerpo Central**:
    - Inicialmente muestra un texto indicando "Seleccione una imagen del medidor".
    - Después de seleccionar una imagen, muestra la imagen seleccionada en un contenedor de 300x300.
    - Se incluye un manejo de errores visual (`Icon(Icons.error)`) para la carga de imágenes, especialmente relevante para la plataforma web.
  - **Botón de Acción Flotante (FAB)**: Un `FloatingActionButton.extended` con el texto "Seleccionar Imagen" y un ícono de `photo_library`.

### Lógica y Funcionalidad
- **Estado de la App**: La pantalla principal es un `StatefulWidget` (`ListaApartamentos`) para poder gestionar el estado de la imagen seleccionada.
- **Selección de Imagen**:
  - Se utiliza el paquete `image_picker` para obtener una imagen de la galería del dispositivo (`ImageSource.gallery`).
  - La función `_seleccionarImagen` es asíncrona (`async`/`await`) para no bloquear la interfaz de usuario.
  - La imagen seleccionada se almacena en una variable de estado `_imageFile` de tipo `XFile?`.
  - `setState` se utiliza para redibujar la pantalla y mostrar la imagen una vez que ha sido seleccionada.
- **Compatibilidad de Plataforma**:
  - El `import 'dart:io';` fue eliminado para asegurar la compatibilidad con la web.
  - Para mostrar la imagen, se utiliza `Image.network(_imageFile!.path)`, que es un método compatible con web para acceder a la ruta del archivo proporcionada por `image_picker`.

## Plan de Implementación Actual

1.  **Corregir `pubspec.yaml`**: La dependencia `image_picker` tenía un problema de indentación.
    - **Acción**: Se ejecutó `flutter pub add image_picker` para añadir la dependencia con el formato correcto.

2.  **Resolver Conflicto de `dart:io`**: El `import 'dart:io';` no es compatible con la plataforma web.
    - **Acción**: Se eliminó la línea `import 'dart:io';` del archivo `lib/main.dart`.

3.  **Implementar Vista de Imagen**: Se modificó el widget para mostrar la imagen seleccionada.
    - **Acción**:
        - Se añadió una variable de estado `_imageFile` para almacenar el archivo de la imagen.
        - Se modificó la función de selección para que actualice el estado con `setState`.
        - Se cambió el cuerpo de la pantalla para mostrar la imagen usando `Image.network()` si `_imageFile` no es nulo, o un texto de marcador de posición si lo es.

