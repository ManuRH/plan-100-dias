# Pendientes · SYSTEM · PLAN 100 DÍAS

Lista de lo que **no** está montado, para retomarlo si el sistema funciona y se amplía a otros
roadmaps. Decidido el 25/12/2026: antes del 2 de enero solo se montan el castigo (hecho) y la
recompensa (hechos el 26/12/2026); todo lo demás espera aquí.

Regla para sacar algo de esta lista: tiene que hacer que se produzca más, no solo que la app
se parezca más a la serie.

## Montado (para saber de dónde se parte)

Reglas vigentes a 26/12/2026, según la última especificación de Manuel de ese día. Sustituyen a
todas las versiones anteriores; lo que cambió por el camino está en «Historial de cambios».

- Misión diaria con XP, niveles, 4 estadísticas automáticas (Ventas, Creación, Cuerpo, Mente),
  rangos E–S por resultados reales, 2 jefes (clientes) y el Challenge de 30 días.
- Sincronización entre dispositivos con Supabase.

### Daily

- **100 contactos**, **clientes actuales** (+ Curso SEO hasta el 4 feb; domingos fuera del
  Challenge no aplica), **vídeo IA**, **IA News**, **10.000 pasos**, **lectura 1 h + 1 idea**.
- **Vídeo IA: 1 al día durante todo el 100x100, Challenge incluido.** No pasa a 2 el 6 de
  febrero. Los 2 al día empiezan solo cuando terminan los 100 contactos, al firmar el segundo
  cliente nuevo.
- **CrossFit** no es diario: cuota de 3 sesiones por semana, de lunes a domingo. Kite, surf y
  otros deportes no cuentan.

### Castigo

- **Penalización física por objetivo fallado**, sumadas si fallan varios:
  contactos → 100 burpees · vídeo → 100 sentadillas por cada vídeo que falte · pasos → 5 km corriendo ·
  lectura → 10 planchas de 1 minuto · clientes → 100 flexiones · IA News → 100 abdominales ·
  CrossFit → 100 burpees si el domingo la semana cierra con menos de 3 sesiones.
- **Deuda:** solo de contactos y de vídeos. Se acumula, no caduca, no se borra el domingo y no
  tiene tope. Lo hecho paga primero la deuda más antigua. La penalización no la borra.
- **Bloqueo en rojo:** al día siguiente, con penalizaciones pendientes o deuda, la app se pone
  en rojo. No deja hacer nada hasta marcar cada penalización. Después sigue en rojo hasta
  saldar la deuda.
- **La deuda va primero:** con deuda, el daily y el premio del día no cuentan. Aun así se pueden
  marcar pasos, lectura, clientes, IA News y CrossFit; lo marcado no penaliza aunque quede
  deuda.

### Premio diario

- Hasta 1 hora de series, máximo 2 o 3 capítulos, después de la lectura. El capítulo de la cena
  no cuenta. Solo con el daily completo, IA News incluido, y sin deuda.
- Con el daily completo y sin deuda: animación «Día finalizado» y después la caja. Si falta
  algo o hay deuda, ni animación ni caja.
- Un día sin CrossFit no impide el premio. El domingo que cierra con menos de 3 sesiones no hay
  premio.

### Premios especiales (fuera de la caja diaria)

- Primer cliente nuevo → un Kindle, de unos 450 €.
- Segundo cliente nuevo → una Bambu Lab, de unos 750 €. Termina el juego de prospección. No
  cierra la app. No puede ser menor que el del primer cliente.
- Challenge completado → unas Meta Ray-Ban o unas Meta Oakley. Generación y modelo sin decidir.
- Terminar los 100 días, el 11 de abril → una experiencia de vueltas con un superdeportivo en
  un circuito. Coche, circuito y vueltas sin decidir. No es ganar el juego. Si el segundo
  cliente firma antes del 11 de abril, este premio no se suma a la Bambu Lab.

### Challenge

- Trabajar 12 horas al día durante 30 días, del 6 de febrero al 7 de marzo de 2027.
- Manuel marca cada día si cumplió las 12 horas. La app no cuenta las horas de otra forma.
- Un solo día con menos de 12 horas lo da por perdido. Ya no vale el 90 %.
- Si se pierde, solo se para el Challenge: el 100x100 sigue. Sin gafas, sin título y sin rango B.
- Se hace igual si el segundo cliente firma antes del 6 de febrero, y sigue si firma dentro.
- Después de firmar el segundo cliente, un día del Challenge que no se cumpla sigue teniendo
  penalización y deuda. Sin prospección, las 12 horas van al objetivo siguiente: leer sobre IA
  o sobre el negocio de la comunidad de Skool, cursos de IA para hacer los vídeos, o hacer
  vídeos de IA.
- **Rango B:** solo si se terminan los 30 días con 12 horas.

### Segundo cliente

- Termina el juego de prospección del 100x100 y lo gana. La app no se cierra.
- Los 100 contactos dejan de ser objetivo y la cuota de vídeo pasa a 2 al día.

### Títulos

Ningún título muestra «nivel 1»: la primera vez sale solo el nombre. El nivel aparece al lado
desde el nivel 2.

- «Cazador de clientes»: se gana con el primer cliente nuevo; cada cliente cerrado después
  sube un nivel. El segundo cliente lo deja en nivel 2 y sigue siendo el que gana el juego.
- «Centurión de los 100»: al completar un 100x100. Sube con cada 100x100 completado. Cerrar
  clientes no lo sube.
- «Devorador de horas (30x12)»: solo al completar los 30 días seguidos de 12 horas. Sube un
  nivel con cada Challenge igual que se complete después. Un reto de otro tipo no lo sube.
- «Forjador de SEO»: al terminar el Curso de SEO, el 4 de febrero de 2027. Sin niveles todavía.

Decisiones de implementación que tomó Claude y Manuel puede cambiar:

- **Días posteriores a la firma y fuera del Challenge:** no fallan ni generan deuda. Es la
  regla de la primera especificación («los días posteriores no fallan»), que la última solo
  cambia para los días del Challenge. **Pendiente de que Manuel lo confirme.**
- **Qué es «completar un 100x100»** (premio del circuito y título «Centurión»): llegar al 11 de
  abril sin haber firmado antes el segundo cliente, sin deuda de contactos ni de vídeos y sin
  penalizaciones pendientes. Sale el 11 de abril si ese día queda completo, o después en cuanto
  no quede deuda ni penalización. **Pendiente de que Manuel lo confirme.**
- **Si el segundo cliente firma antes del 11 de abril**, «Centurión» tampoco se gana: desde la
  firma no hay 100 contactos que completar. **Pendiente de que Manuel lo confirme.**
- Los 2 vídeos al día empiezan el día siguiente a la firma, no el mismo día (confirmado por
  Manuel el 26/12).
- **Vídeo con cuota de 2 (confirmado por Manuel el 26/12):** 100 sentadillas por cada vídeo de
  la cuota del día que falte: 100 si falta uno, 200 si faltan los dos. Como lo hecho paga
  primero la deuda, un vídeo publicado con 2 de deuda no descuenta de los dos del día.
- **«Forjador de SEO»:** la app lo da cuando el hito «Evento presencial fin Curso SEO» está
  marcado y la fecha es 4 de febrero o posterior. Es la única marca de fin de curso que hay.
- Los niveles 2 de «Centurión» y «Devorador» no se pueden alcanzar en esta app: solo hay un
  100x100 y un Challenge. Queda escrito para la versión siguiente.
- Si el Challenge se pierde, los días posteriores a la firma dejan de ser «días del Challenge»
  y vuelven a no fallar. El día que lo pierde sí penaliza.
- La marca de 12 horas no da XP, no penaliza y no entra en el premio diario: solo decide si el
  Challenge sigue vivo. Se puede marcar hoy o un día ya pasado, nunca uno futuro. Un día
  cerrado sin marca pierde el Challenge; marcarlo después lo recupera, y eso depende de la
  honestidad de quien la usa.
- Después de la firma, hacer 100 contactos sigue sumando su check y sus +50 XP, como CrossFit.
- Las penalizaciones de días anteriores a la firma que sigan sin cumplir se siguen debiendo.
- Quitar un cliente con el botón − reabre las reglas de prospección y devuelve su premio y su
  nivel de título a como estaban.
- El rango S sigue saliendo con el segundo cliente.
- Pagar deuda no da XP atrasado: el XP de contactos y de vídeo solo se gana el día en que se
  llega a deuda + meta. Los checks marcados con deuda dan su XP al marcarlos.
- Con deuda y las penalizaciones ya marcadas, «en rojo» es el color de toda la app y que ni el
  daily ni el premio cuentan. No hay nada que no se pueda pulsar.
- El fin de semana del 2–3 de enero no tiene cuota de CrossFit (la semana no es completa).
- El bloqueo tiene un botón «Corregir día» para apuntar algo hecho y no registrado.
- En el mapa, el rojo significa «cerrado sin los contactos que tocaban»; después de la firma,
  dentro del Challenge, «cerrado sin nada apuntado».
- Un dispositivo sin sesión y sin datos no se bloquea.
- Hoy se ve un aviso con lo que tocaría mañana si el día cerrara tal como está.
- Al mirar un día futuro, la deuda que se enseña es la que hoy sigue sin pagar.
- La animación y la caja solo salen en el día de hoy. La caja abierta se guarda por dispositivo.
- Con el teclado abierto la animación espera a que se cierre.
- Los premios especiales y los títulos se ven desde el principio en la pestaña Sistema, como
  pendientes o ganados. Al cumplirse un premio sale un aviso a pantalla completa, una vez por
  dispositivo; con la app bloqueada, espera al desbloqueo.
- La app no puede comprobar las series ni las 12 horas: dependen de quien la usa.

Historial de cambios de criterio (para no volver a montar algo ya descartado):

- IA News: «fallo pequeño» (25/12 mañana) → penaliza con 100 abdominales (25/12 tarde).
- Deuda: bloqueaba el resto de checks (25/12) → ya no los bloquea (26/12).
- Segundo cliente: cerraba la app y congelaba la cuenta (25/12) → la app no se cierra (26/12).
- Vídeo: 2 al día desde el 6 feb con 200 sentadillas → 1 al día en todo el 100x100 (26/12).
- Challenge: 27 días «en verde» de 30 (90 %) → los 30 días con 12 horas marcadas (26/12).
- Títulos: descartados el 25/12 → tres títulos el 26/12 → cuatro, sin «nivel 1» (26/12).
- Vídeo con cuota de 2: 100 sentadillas fijas → 100 por cada vídeo que falte (26/12).

## En decisión

Regla: los premios se deciden juntos antes de programarlos.

- **Generación y modelo de las gafas.**
- **Coche, circuito y número de vueltas** del premio del día 100.
- **Grupo «Marketing»** de títulos: la agrupación no está cerrada. Sin crear.
- **Ruleta u otra animación** cuando un título sube a nivel 2: sin cerrar. Sin programar.
- **Niveles de «Forjador de SEO».**
- **Retos de la parte dos** y cómo registrar las 12 horas después de la firma, aparte de la
  marca. Sin programar.
- Las tres decisiones marcadas arriba como pendientes de confirmar.

## Pendiente, mecánicas de la serie sin montar

| Mecánica | Qué sería en la app | Nota |
|---|---|---|
| Racha | Días seguidos con la diaria hecha, con premio fijo a 7 y a 30 días | Lo más barato de montar |
| Caja bendita | Con los 6 checks del día, elegir el premio en vez de sacarlo al azar | En la serie: «lo que quieres» frente a «lo que necesitas» |
| Títulos | Montados tres el 26/12/2026 (ver arriba). Hoy son solo insignia: no cambian nada | Falta decidir si dan algo |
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
- La animación de día finalizado, la caja y los avisos de premio especial vistos en el iPhone
  (probados solo en el ordenador, con fechas simuladas).
- La app en rojo vista en el iPhone.
- La marca de 12 horas del Challenge, los títulos y el premio del día 100 vistos en el iPhone.
- El bloqueo con sesión iniciada: espera a la primera descarga de datos antes de bloquear.

## Referencia

- Informe sobre cómo funciona el Sistema en la serie: `reports/Sistema de Solo Leveling.md`
  (carpeta local, no se publica).
