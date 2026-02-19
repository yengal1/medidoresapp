# MedidoresApp 📊

**MedidoresApp** es una solución integral diseñada para la gestión y monitoreo de lecturas de medidores. El proyecto destaca por una arquitectura desacoplada que garantiza escalabilidad y eficiencia en el manejo de datos en tiempo real.

## 🏗️ Arquitectura del Proyecto

El sistema se divide en dos componentes principales para separar la lógica de negocio de la interfaz de usuario:

### 🖥️ Backend (Servidor y Base de Datos)
Desarrollado en **Visual Studio**, encargado de la persistencia de datos y la lógica del servidor.
* **Lenguaje/Framework:** [Inserta aquí si es .NET Core, C#, etc.]
* **Base de Datos:** MySQL (Relacional), optimizada para el almacenamiento de registros históricos de medidores.
* **Herramientas:** Visual Studio para la gestión del API y despliegue.

### 📱 Frontend (Aplicación Móvil)
Una interfaz moderna y reactiva construida con **Flutter**.
* **Framework:** Flutter / Dart.
* **Gestión de Estado:** Provider (asegurando un flujo de datos limpio).
* **Compatibilidad:** Multiplataforma (Android e iOS).

---

## 🚀 Características Principales

* **Sincronización en Tiempo Real:** Comunicación fluida entre el frontend móvil y el backend en MySQL.
* **Interfaz Intuitiva:** Diseño centrado en el usuario para facilitar la toma de lecturas en campo.
* **Seguridad de Datos:** Validación de usuarios y consistencia en el registro de mediciones.

## 🛠️ Tecnologías Utilizadas

| Componente | Tecnología |
| :--- | :--- |
| **Frontend** | Flutter, Dart, Provider |
| **Backend** | Visual Studio, python |
| **Base de Datos** | MySQL |
| **Control de Versiones** | Git / GitHub |

### 🌐 Conectividad y Pruebas (Networking)
Para las pruebas de integración entre el Frontend (Flutter) y el Backend (VS/MySQL), se implementó un túnel seguro mediante **ngrok**. Esto permite:
* Exponer el API local de Visual Studio a una URL pública segura (HTTPS).
* Realizar pruebas de consumo de servicios desde dispositivos físicos fuera de la red local.
* Simular latencia de red real para optimizar el rendimiento de la aplicación.

---

## ⚙️ Configuración e Instalación

1. **Prerrequisitos:** Tener instalado el SDK de Flutter y el entorno de MySQL.
2. **Clonar el repositorio:**
   ```bash
   git clone [https://github.com/yengal1/medidoresapp.git](https://github.com/yengal1/medidoresapp.git)

