# Pendientes · SYSTEM · PLAN 100 DÍAS

Lista de lo que **no** está montado, para retomarlo si el sistema funciona y se amplía a otros
roadmaps. Decidido el 25/12/2026: antes del 2 de enero solo se montan el castigo (hecho) y la
recompensa diaria (sin decidir); todo lo demás espera aquí.

Regla para sacar algo de esta lista: tiene que hacer que se produzca más, no solo que la app
se parezca más a la serie.

## Montado (para saber de dónde se parte)

- Misión diaria con 7 checks (100 contactos, agencia, vídeo IA, IA News, CrossFit, 10.000 pasos,
  lectura) y XP, niveles, 4 estadísticas automáticas (Ventas, Creación,
  Cuerpo, Mente), rangos E–S por resultados reales, 2 jefes (clientes) y el Challenge de 30 días.
- Sincronización entre dispositivos con Supabase.
- Recompensa actual: solo XP, que no desbloquea nada.

### Castigo (decidido y montado el 25/12/2026)

- **Penaliza todo:** 100 contactos, clientes actuales, vídeo IA, IA News, 10.000 pasos, lectura
  y la cuota de CrossFit. (IA News pasó a penalizar en la segunda especificación de Manuel, la
  tarde del 25/12/2026; antes era «fallo pequeño».)
- **Penalización física por objetivo fallado**, sumadas si fallan varios:
  contactos → 100 burpees · vídeo → 100 sentadillas por vídeo que falte (200 si faltan los dos) ·
  pasos → 5 km corriendo · lectura → 10 planchas de 1 minuto · clientes → 100 flexiones ·
  IA News → 100 abdominales ·
  CrossFit → 100 burpees si el domingo la semana cierra con menos de 3 sesiones.
- **Bloqueo:** al día siguiente la app se pone en rojo y no deja hacer nada hasta marcar cada
  penalización como cumplida. Si pasan varios días sin abrirla, salen todas juntas.
- **Deuda:** solo de contactos y de vídeos. Lo que falta se acumula, no caduca y no tiene tope.
  Lo hecho paga primero la deuda más antigua y después lo del día, así que el día solo se cumple
  al llegar a deuda + meta (con 100 de deuda, hoy tocan 200). Cumplir la penalización no la borra.
  Mientras haya deuda sin cerrar, cada día vuelve a tener su penalización.
- **La deuda va primero (segunda especificación, 25/12/2026):** después de las penalizaciones,
  la app no abre el resto del daily hasta saldar la deuda con la que empezó el día. Mientras
  quede deuda solo se pueden apuntar contactos y vídeos; clientes, IA News, CrossFit, pasos y
  lectura quedan bloqueados. Caso peor: si la deuda no se salda ese día, esos checks cierran
  sin marcar y al día siguiente caen todas sus penalizaciones, aunque se hayan hecho.
- **CrossFit:** cuota mínima de 3 sesiones por semana, de lunes a domingo. No falla cada día sin
  CrossFit. Kite, surf y otros deportes no cuentan. +10 XP por sesión, como antes.
- **Victoria y cierre (decidido por Manuel el 25/12/2026):** al firmar el segundo cliente el reto
  se termina ahí. El día de la firma es el último que cuenta: no falla, no genera deuda y la
  deuda que hubiera desaparece. La cuenta (contactos, vídeos, XP, nivel, día N de 100,
  estadísticas) queda congelada en ese día. Los días posteriores no cuentan y no se pueden
  editar. La app ha cumplido su función: lo siguiente es una versión nueva con el plan 2 y el
  roadmap, no seguir con esta.
- **Sin decidir:** qué se gana al superar el reto (rango S, título tipo «cold outreach
  conseguido» u otra cosa). Manuel dijo «ya hablaremos». Hoy la app da rango S al segundo
  cliente; es provisional.

Decisiones de implementación que tomó Claude y Manuel puede cambiar:

- Las penalizaciones de días anteriores a la firma que sigan sin cumplir se siguen debiendo: la
  app bloquea hasta marcarlas aunque el reto ya esté superado.
- Si se quita un cliente (botón −) y quedan menos de dos, el reto se reabre con todas sus reglas.
- El rango S provisional es «reto superado: 2 clientes dentro de los 100 días». Antes pedía
  además 90 días con 100 contactos.
- Pagar deuda no da XP atrasado: el XP de contactos y de vídeo solo se gana el día en que se
  llega a deuda + meta.
- El fin de semana del 2–3 de enero no tiene cuota de CrossFit (la semana no es completa).
- El bloqueo tiene un botón «Corregir día» para apuntar algo hecho y no registrado. Es la única
  salida sin cumplir la penalización y depende de la honestidad de quien la usa.
- En el mapa, el rojo sigue significando «cerrado sin los contactos que tocaban»; los demás
  fallos se ven en la penalización del día, no en el color.
- Un dispositivo sin sesión y sin datos no se bloquea, para no castigar por datos que no tiene.
- Hoy se ve un aviso con lo que tocaría mañana si el día cerrara tal como está.
- Con deuda, el bloqueo del daily deja apuntar contactos y vídeos (si no, la deuda no se podría
  pagar) y también respuestas y llamadas, que van en la misma tarjeta.
- Al mirar un día futuro, la deuda que se enseña es la que hoy sigue sin pagar, no una
  previsión de lo que faltará si hoy cierra mal.

## En decisión

Regla: los premios se deciden juntos antes de programarlos.

- **Recompensa diaria.** Decidido el 25/12/2026 y montado: el premio es estricto. Solo hay
  premio el día en que se cumplen todos los objetivos que aplican, IA News incluido, y sin
  deuda de contactos ni de vídeos. La app enseña «Premio del día · ganado / no» y lo exporta
  en el CSV. CrossFit no entra salvo el día en que se marca (no es diario).
  **Sin decidir y sin montar:** el tipo de premio y la lista. Opciones sobre la mesa: caja al
  azar con premios reales de una lista propia, premio fijo escrito cada mañana, monedas
  canjeables por premios mayores, o premio dentro del juego. Perder el premio no es el
  castigo: el castigo es la penalización física.

## Pendiente, mecánicas de la serie sin montar

| Mecánica | Qué sería en la app | Nota |
|---|---|---|
| Racha | Días seguidos con la diaria hecha, con premio fijo a 7 y a 30 días | Lo más barato de montar |
| Caja bendita | Con los 6 checks del día, elegir el premio en vez de sacarlo al azar | En la serie: «lo que quieres» frente a «lo que necesitas» |
| Títulos | Insignias con efecto por logros concretos (p. ej. 7 días seguidos, primer cliente) | Solo decoración si no cambian nada |
| Puntos de estadística | Puntos libres a repartir en vez de estadísticas automáticas | Habría que decidir qué desbloquea cada estadística |
| Cambio de clase | Hito a mitad de plan que cambia las reglas (p. ej. tras el Challenge) | En la serie llega al nivel 40 |
| Tienda y oro | Moneda ganada con la diaria para comprar premios de la lista | Convierte la caja al azar en elección |
| Misiones de emergencia | Retos puntuales con plazo corto (p. ej. 20 contactos en 1 hora) | — |
| Mazmorras con llave | Bloques de trabajo profundo que se desbloquean con rachas | — |
| Recuperación de estado | Un comodín guardable que perdona un día | Riesgo: quita filo al castigo |

## Pendiente, ampliación a otros roadmaps

- Este plan de 100 días es la prueba. Si se supera (dos clientes firmados), el siguiente paso es
  un título o cambio de clase por haberlo pasado y rehacer la app para el roadmap de vida.

- Hoy las fechas, los hitos y la misión diaria están escritos dentro del código para un solo plan
  (2 ene – 11 abr 2027). Para usarlo con otros roadmaps hay que sacar eso a una configuración:
  nombre del plan, fechas, misión diaria, checks, hitos y condiciones de rango.
- Varios planes a la vez o uno detrás de otro, con historial.

## Sin comprobar

- Marcar algo en el iPhone y verlo en el Mac (el sentido contrario sí está comprobado).
- Uso sin conexión en el iPhone.
- La barra inferior corregida, vista en el iPhone.
- La pantalla de bloqueo y el check de pasos vistos en el iPhone (probados solo en el ordenador).
- El bloqueo con sesión iniciada: espera a la primera descarga de datos antes de bloquear.

## Referencia

- Informe sobre cómo funciona el Sistema en la serie: `reports/Sistema de Solo Leveling.md`
  (carpeta local, no se publica).
