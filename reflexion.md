# Reflexiones sobre Estructuras de Datos en Redes de Petri

## Listas de Pares Ordenados
- **Ventajas:** Es un modelo fácil de leer y programar. La lógica para obtener el *preset* y el *postset* es simétrica y muy directa.
- **Desventajas:** Es ineficiente. Las operaciones de búsqueda (revisar qué nodo va hacia dónde) tienen complejidad lineal $O(n)$, ya que se requiere recorrer la lista completa en cada iteración de `enablement` o `fire`.

## Mapa de Adyacencia
- **Ventajas:** Obtener el *postset* es extremadamente eficiente. Al usar un mapa, la búsqueda por clave es instantánea ($O(1)$).
- **Desventajas:** Como el mapa solo guarda relaciones direccionales hacia adelante, calcular el *preset* (de dónde provienen las conexiones) obliga a iterar y filtrar todos los elementos del mapa, eliminando la ventaja de rendimiento original en esa operación específica.

## Estructura para el Marcado
Se optó por usar `MapSet` (conjuntos) para el marcado porque la red es 1-safe. Esto permite aplicar operaciones nativas de teoría de conjuntos, mapeando perfectamente la fórmula matemática de ejecución: $M' = (M \setminus \bullet t) \cup t \bullet$.