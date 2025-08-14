# 📍 UALAChallenge

Una app iOS construida en **SwiftUI** con arquitectura **MVVM + Repository Pattern** y persistencia local usando **SwiftData**.  
Permite listar ciudades, ver detalles, agregar a favoritos y mostrar información extra como población y zona horaria.

---

## 🛠 Arquitectura

Se utilizó **MVVM + Repository Pattern** (Modelo - Vista - ViewModel) logrando:

- Reactividad nativa con **SwiftUI**.
- Separación de responsabilidades para facilitar escalabilidad.
- Integración del **patrón repositorio** que desacopla la capa de datos, permitiendo cambiar la fuente (API, persistencia local) sin alterar la arquitectura.
- Robustez frente a cambios en el backend sin romper la aplicación.

---

## 📦 Dependencias

- **SwiftData** – Persistencia local.
- **MapKit** – Mostrar ubicación de ciudades.
- **XCTest** – Tests unitarios y de UI.

---

## 📦 Recomendaciónes

- **SwiftLint** – Limpieza y buenas prácticas del código.

---

## 🚀 Ejecución

1. Abrir el proyecto en **Xcode 16+**
2. Seleccionar el esquema `UALAChallenge`
3. Ejecutar en simulador iOS 18.5 o posterior

## 📦 Decisiones tomadas

- **SwiftData** –
- **Se priorizó SwiftData ante Core Data** por:

  - Facilidad de uso.
  - Escalabilidad.
  - Evolución natural de Core Data.
  - Curva de aprendizaje menor.
  - Integración directa con el ciclo de vida de la app usando `.modelContainer`, `@Query` y `@ModelContext` sin boilerplate extra.

- **Se priorizó SwiftData ante Realm** por:

  - Realm no es nativo y requiere SDK adicional.
  - Migraciones manuales en cambios de schema importantes.
  - No se requería retrocompatibilidad ya que la app apunta a la última versión de iOS.

- **Se priorizó SwiftData ante UserDefaults** (para las ciudades y favoritos) por:
  - Permite guardar modelos complejos sin serialización manual.
  - Soporte de filtrado, ordenamiento y búsquedas con `#Predicate`.
  - Manejo eficiente de datasets grandes.
  - Contexto transaccional para consistencia de datos.

---

### **MapKit**

- Se utilizó por ser una librería nativa, con integración sencilla y sin dependencias externas, en lugar de Google Maps.

---

### **XCTest**

- Tests unitarios para garantizar la calidad del código.

---

### **Método de búsqueda**

- Uso de diccionarios para búsquedas optimizadas.
- Complejidad O(1) para mejorar rendimiento y experiencia de usuario.

---

### **DTOs y Mappers**

- Se utilizó el patrón **DTO (Data Transfer Object)** junto con mapeadores para:
  - **Aislar cambios en la API** (modificaciones en nombres de campos o estructuras).
  - **Evitar sobrecarga de datos** cargando solo lo necesario.
  - **Validar y transformar datos** antes de pasarlos al modelo de dominio.
  - **Mantener separación de responsabilidades** según SOLID.

---

### **Interfaz gráfica**

- Comparación de horario local para mostrar si en la ciudad es de día o de noche.
- Detalles de accesibilidad para hacer la app más inclusiva.
- Pull-to-refresh para actualizar datos sin perder favoritos.

---

## 📦 Aclaraciones y futuras mejoras

1. Solo se creó un DTO y mapper como ejemplo por el tiempo limitado.
2. Las constantes deberían estar en un archivo centralizado y localizable.
3. No se implementaron entornos (DEV, STG, PROD) para simplificar el challenge.
4. Todo se trabajó en una sola rama por simplicidad (en producción se usaría Gitflow).
5. Uso de protocolos para inyección de dependencias y facilidad de testing.
6. **Futuras mejoras**:
   - Popups y notificaciones para errores o información relevante.
   - Tests de performance más estrictos.
   - Modo offline.
   - Dark Mode.
   - Encriptado de datos sensibles.
   - IA que recuerde búsquedas frecuentes y las precargue.

---

Adjunto el PDF del Challenge:

[📄 Ver documentación en PDF](https://github.com/SelenaGarcia/UALAChallenge/blob/main/Mobile_Challenge_Engineer.pdf)
