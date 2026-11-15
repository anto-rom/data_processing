# Rúbrica: Proyecto práctico final (E5)

**Peso en la nota: 70%.**
**Plazo: 31 de diciembre de 2026.**

Esta rúbrica es pública desde el primer día. Todo lo evaluado aparece aquí y en el enunciado (`blocks/b05-productivizacion/exercise/README.md`). Sin requisitos ocultos.

## Fórmula

```
nota_proyecto = (puntos_obtenidos / 35) × 7
```

Máximo 35 puntos. Cada criterio tiene 0, 0.5, 1 o 2 puntos según se indique.

---

## Criterios

### A. Ingesta y validación en Python (6 puntos)

| ID | Criterio | Pts | 0 | 0.5 | 1 |
|---|---|---|---|---|---|
| C1 | Lee los 3 ficheros crudos con el encoding/formato correcto | 2 | No lee alguno | Lee pero sin tratar encoding | Lee los 3 correctamente |
| C2 | Limpieza inicial aplicada (dedup, nulos, fechas, texto) | 2 | No limpia | Limpieza parcial | Limpieza completa y documentada |
| C3 | Validación de esquema con Pandera | 2 | No valida | Schema presente pero no se ejecuta | Schema que valida y rechaza datos malos |

### B. Proyecto dbt por capas (8 puntos)

| ID | Criterio | Pts | 0 | 0.5 | 1 | 2 |
|---|---|---|---|---|---|---|
| C4 | Capas staging / intermediate / marts separadas | 2 | Sin capas | Capas mezcladas | Capas correctas | — |
| C5 | Al menos 3 staging + 1 intermediate + 2 marts | 2 | Menos de 3 modelos | 3-4 modelos | 5-6 modelos | Más de 6 |
| C6 | Uso correcto de ref() y source() | 2 | No los usa | Mezcla source/ref | Correcto y con linaje | — |
| C7 | Convenciones de nomenclatura (stg_, int_, fct_, dim_) | 2 | Sin convención | Parcial | Completa | — |

### C. Modelo incremental (6 puntos)

| ID | Criterio | Pts | 0 | 0.5 | 1 | 2 |
|---|---|---|---|---|---|---|
| C8 | Modelo incremental con unique_key | 2 | No incremental | Incremental sin unique_key | Correcto | — |
| C9 | Verificación ante reejecución (sin duplicados) | 2 | No verifica | Verifica una vez | Demuestra doble ejecución | — |
| C10 | Filtro incremental con is_incremental() | 2 | No filtra | Filtra pero mal | Filtro correcto | — |

### D. Tests de calidad (6 puntos)

| ID | Criterio | Pts | 0 | 0.5 | 1 | 2 |
|---|---|---|---|---|---|---|
| C11 | Tests dbt declarados (unique, not_null, accepted_values) | 2 | Sin tests | 1-2 tests | 3+ tests variados | — |
| C12 | Tests pasan con dbt test | 2 | Fallan | Algunos pass | Todos pass | — |
| C13 | Tests proporcionados (sin ruido, sin warns masivos) | 2 | Ruido | Algunos justificados | Cada test justificado | — |

### E. Documentación (5 puntos)

| ID | Criterio | Pts | 0 | 0.5 | 1 | 2 |
|---|---|---|---|---|---|---|
| C14 | Descripciones de modelos en schema.yml | 2 | Sin descripciones | Parciales | Todas las capas | — |
| C15 | Descripciones de columnas (al menos 5) | 1 | Ninguna | 1-4 | 5+ | — |
| C16 | dbt docs generate ejecutable | 2 | No genera | Genera con errores | Genera correctamente | — |

### F. README y reproducibilidad (4 puntos)

| ID | Criterio | Pts | 0 | 0.5 | 1 | 2 |
|---|---|---|---|---|---|---|
| C17 | README con decisiones de diseño justificadas | 2 | Sin README | Decisiones sin justificar | Decisiones + porqué | — |
| C18 | Instrucciones para reproducir desde cero | 2 | No reproduce | Requiere pasos no documentados | Reproduce limpio | — |

---

## Resumen de ponderación

| Bloque | Criterios | Puntos |
|---|---|---|
| A. Ingesta y validación | C1-C3 | 6 |
| B. Proyecto dbt | C4-C7 | 8 |
| C. Incremental | C8-C10 | 6 |
| D. Tests | C11-C13 | 6 |
| E. Documentación | C14-C16 | 5 |
| F. README | C17-C18 | 4 |
| **Total** | | **35** |

**Nota final del proyecto = (puntos / 35) × 7.**

---

## Reglas de corrección

1. **Evidencia requerida:** toda puntuación > 0 requiere evidencia citada (ruta/archivo, comando + salida, o fragmento de código).
2. **No inferir intención.** Si no está escrito, no existe.
3. **Incertidumbre:** si un criterio es ambiguo, marcarlo y preguntar al instructor.
4. **Autoría:** si el proyecto no puede ser del alumno (indicios de uso masivo de IA sin comprensión), revisión manual obligatoria.
5. **Sin defensa:** si el instructor lo solicita, se puede pedir una breve defensa oral. Sin ella no hay nota si hay dudas de autoría.

## Criterios de alta calidad (lo que separa un 6 de un 9)

- Las decisiones del README explican **por qué**, no solo **qué**.
- Los tests detectan fallos reales del dataset Nexo (encoding, duplicados, nulos).
- El incremental está bien diseñado: no solo declarado.
- La documentación permite que un nuevo ingeniero entienda el modelo sin preguntar.
- El pipeline se ejecuta limpio desde cero sin pasos ocultos.
