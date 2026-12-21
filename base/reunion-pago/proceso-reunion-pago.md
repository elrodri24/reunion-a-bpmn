# Pago a proveedores

**Estado:** Aprobado (ronda 2 de 2, con preguntas abiertas). Dibujo aceptado como base el 2026-12-21; p17 agregada y aprobada en la ronda 2.
**Nivel:** Por confirmar
**Versión:** AS-IS
**Fuente:** reuniones/ejemplo-pago-proveedores.vtt (sin fecha en el archivo)
**Inicia con:** Factura de proveedor recibida. **Termina con:** Pago ejecutado y comunicado / Factura devuelta / Pendiente de definir: factura no aprobada

## Pasos
| ID | Rol | Tipo | Paso | Sistema | Sigue a | Evidencia |
|---|---|---|---|---|---|---|
| p1 | Cuentas por pagar | Inicio | Factura de proveedor recibida | - | p2 | 00:00:15 "nos llega la factura del proveedor" |
| p2 | Cuentas por pagar | Tarea de usuario | Registrar factura | Sistema por confirmar | p3 | 00:00:15 "la registro en el sistema" |
| p3 | Cuentas por pagar | Tarea | Comparar factura con orden de compra | - | p4 | 00:00:28 "la comparo con la orden de compra" |
| p4 | Cuentas por pagar | Decisión | ¿Factura coincide con la orden de compra? | - | Sí: p7 / No: p5 | 00:00:28 "Si no coincide, la devuelvo al proveedor" |
| p5 | Cuentas por pagar | Envío | Devolver factura al proveedor | - | p6 | 00:00:28 "la devuelvo al proveedor" |
| p6 | Cuentas por pagar | Fin | Factura devuelta | - | - | 00:00:28 "ahí termina para nosotros" |
| p7 | Cuentas por pagar | Decisión | ¿Monto supera el límite? | - | Sí: p8 / No: p11 | 00:00:47 "Si coincide depende del monto" |
| p8 | Jefe de finanzas | Tarea | Revisar factura | - | p9 | 00:01:03 "Como jefe de finanzas reviso esas facturas" |
| p9 | Jefe de finanzas | Decisión | ¿Factura aprobada? | - | Sí: p11 / No: p10 | 00:01:23 "¿qué pasa si no la apruebas?" |
| p10 | Jefe de finanzas | Fin | Pendiente de definir: factura no aprobada | - | - | 00:01:30 "no tenemos una regla para eso" |
| p11 | Tesorería | Unión de decisión | (unión) | - | p12 | 00:00:47 "va directo a tesorería"; Supuesto S1 |
| p12 | Tesorería | Tarea | Programar pago de facturas aprobadas | - | p13 | 00:01:42 "juntamos las facturas aprobadas y programamos el pago" |
| p13 | Tesorería | Espera | Próximo viernes | - | p14 | 00:01:42 "Los pagos salen solo los viernes" |
| p14 | Tesorería | Tarea | Ejecutar pago en el banco | - | p15 | 00:01:59 "ejecuto el pago en el banco" |
| p15 | Tesorería | Envío | Enviar constancia de pago al proveedor | - | p17 | 00:01:59 "le mando la constancia al proveedor" |
| p17 | Tesorería | Tarea | Archivar constancia | - | p16 | Supuesto S2 |
| p16 | Tesorería | Fin | Pago ejecutado y comunicado | - | - | 00:01:59 "Con eso queda cerrado" |

## Excepciones
- Factura que no coincide con la orden de compra: se devuelve al proveedor y el proceso termina para cuentas por pagar (p5–p6).
- Factura no aprobada por el jefe de finanzas: hoy se resuelve conversando informalmente con cuentas por pagar; no hay regla definida (00:01:30). Queda como `Pendiente de definir` (p10).

## Contradicciones
- **C1. Límite de monto para aprobación (p7).** Cuentas por pagar: "Si pasa de diez mil soles" (00:00:47) y "Yo sigo usando diez mil" (00:01:17). Jefe de finanzas: "el límite es quince mil, lo cambiamos hace unos meses" (00:01:03). La tabla queda neutral: `¿Monto supera el límite?`.

## Supuestos
- **S1.** Las facturas bajo el límite y las aprobadas por el jefe de finanzas siguen el mismo camino en tesorería (p11).
- **S2.** Tesorería archiva la constancia después de enviarla al proveedor (p17). No se dijo en la reunión; se agregó a pedido del revisor en la ronda 2.

## Preguntas abiertas
1. ¿Cuál es el límite vigente: 10 000 o 15 000 soles? ¿"Pasa de" significa estrictamente mayor? (C1)
2. ¿Qué debe pasar con una factura que el jefe de finanzas no aprueba? (p10)
3. ¿En qué sistema se registra la factura? ¿La comparación con la orden de compra se hace en ese mismo sistema? (p2, p3)
4. ¿El pago se ejecuta en una banca electrónica o de otra forma? (p14)
5. ¿Hay una hora o día de corte para que una factura entre en el pago del viernes? (p13)
6. Si el proveedor corrige una factura devuelta, ¿reingresa como factura nueva? (p6)
7. ¿Dónde se archiva la constancia (sistema, carpeta compartida o físico)? (p17)

## Mencionado, pero fuera del proceso
- Conciliación de contabilidad a fin de mes (00:02:13, "ese ya es otro proceso").
