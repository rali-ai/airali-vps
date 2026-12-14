# airali VPS

[中文](./README.md) · [English](./README.en.md) · [한국어](./README.ko.md) · [日本語](./README.ja.md) · [العربية](./README.ar.md) · **Español** · [Français](./README.fr.md) · [Русский](./README.ru.md) · [Deutsch](./README.de.md) · [Português](./README.pt.md)

¿Viajas a un país donde usar internet es complicado? Sigue usando las webs y herramientas de IA de siempre.

<a href="https://airali.me/en/"><picture><source media="(prefers-color-scheme: dark) and (max-width: 600px)" srcset="docs/readme/button-es-narrow-dark.svg"><source media="(max-width: 600px)" srcset="docs/readme/button-es-narrow-light.svg"><source media="(prefers-color-scheme: dark)" srcset="docs/readme/button-es-dark.svg"><img src="docs/readme/button-es-light.svg" width="100%" alt="Aprende paso a paso: configura y verifica · Empieza a aprender · airali.me/en"></picture></a>

Sitio web con el tutorial paso a paso (en inglés y chino): <https://airali.me/en/> (versión en chino: <https://airali.me>)

Cómo funciona: instalas Codex en tu propio ordenador, compras un servidor en el extranjero, dejas que Codex lo configure a distancia con este proyecto e importas una suscripción en tu móvil y tu ordenador. **No instalas nada en el servidor ni tienes que entrar en él.** La conexión es solo tuya; no la compartes con desconocidos.

## Qué obtienes

- **Tu propia conexión** para ordenador, móvil y router. Hay un nodo principal y uno de respaldo: si uno falla, cambia al otro automáticamente.
- **Funciona nada más importarla.** Las reglas para las webs y herramientas de IA más comunes ya vienen configuradas. Las webs de China continental se conectan directamente; todo lo demás pasa por tu servidor.
- **CLIProxyAPI**: tu propio punto de acceso a la API y panel de administración, que se actualiza solo a la última versión.
  - ⚠️ **No conectes una cuenta de Claude a CLIProxyAPI**: la política de Anthropic no lo permite. OpenAI ha dicho que las cuentas de ChatGPT sí se pueden usar así; a mí me encanta usarlo para crear imágenes.
- **Seguro**: el servidor solo acepta la clave de tu ordenador y usa un certificado HTTPS de verdad, así que el navegador nunca avisa de "no seguro".
- **Casi sin mantenimiento**: los certificados, las reglas y CLIProxyAPI se actualizan solos, y la configuración se copia cada día.

## Cuatro pasos

### 1. Instala Codex en tu ordenador

Codex es la app de IA de OpenAI; se entra con un plan de pago de ChatGPT. Se instala en **tu propio ordenador**, no en el servidor.

- **Si empiezas de cero**: instala la app de escritorio. En Windows, busca **Codex** en Microsoft Store e instálala; en Mac, descárgala desde la [web de Codex](https://openai.com/codex/). Ábrela e inicia sesión con tu cuenta de ChatGPT.
- **Si tienes experiencia**: usa [Codex](https://github.com/openai/codex) en la línea de comandos. ¿Ya lo tienes instalado? Ejecuta `codex` en la terminal y háblale directamente.

¿No tienes plan de ChatGPT? En el paso 3 del [sitio web del tutorial](https://airali.me/en/guide/3-deploy/) hay una vía "Type it yourself" (escribirlo todo tú).

### 2. Compra un servidor

El sistema debe ser **Ubuntu 24.04**: BandwagonHost no deja elegirlo al hacer el pedido, así que reinstálalo una vez en KiwiVM cuando el servidor esté listo ([cómo](https://airali.me/en/guide/2-buy-server/#switch-the-os-to-ubuntu)) y usa después la nueva contraseña de root. Cuando el servidor esté listo, apunta tres datos del panel: **IP del servidor, contraseña de root (o archivo de clave) y puerto SSH**. Si es BandwagonHost, apunta también el **VEID y la API Key** (página «API» del menú izquierdo de KiwiVM, [cómo encontrarlos](https://airali.me/en/howto/traffic-and-ip/)) para que el tráfico que muestran las apps coincida con el panel.

Después de comprarlo no tienes que entrar en el servidor ni instalar nada en él: el siguiente paso es cosa de Codex.

### 3. Deja que Codex lo configure

Abre el Codex del paso 1 (también vale cualquier otra herramienta de IA que pueda ejecutar comandos en tu ordenador). Copia el texto de abajo, rellénalo y envíalo:

```text
Configura mi nuevo servidor con el plan "airali VPS", por favor.

Plan: https://github.com/rali-ai/airali-vps
Primero descarga este proyecto en mi ordenador y lee entero
skills/airali-vps/SKILL.md. Sigue sus pasos y reglas al pie de la letra
y usa los scripts del proyecto para configurar y verificar.
Háblame en español, por favor.

Mi servidor:
- IP:
- Acceso: contraseña inicial (déjame escribirla yo; no me pidas que la envíe por el chat)
- Usuario y puerto SSH: por defecto
- Nombre con el que quiero entrar: bwg
- VEID y API Key de BandwagonHost (para el consumo oficial de tráfico; borra esta línea si no es BandwagonHost):
```

Qué rellenar:

- **IP**: la IP del servidor que aparece en el panel.
- **Acceso**: si tu proveedor te dio un archivo de clave, cámbialo por `archivo de clave: ruta del archivo` (un zip vale).
- **Nombre**: cambia `bwg` por el nombre que quieras. Después, con escribir `ssh ese-nombre` entrarás en el servidor.
- **BandwagonHost**: rellena el VEID y la API Key en la última línea. Así las apps leen el cupo de tráfico, el consumo y el día de reinicio directamente de BandwagonHost, y cuadran tanto en el plan de 1 TB como en el de 2 TB. **¿No es BandwagonHost? Borra esa línea**; entonces se muestra sobre 1000 GB al mes.

Si el usuario y el puerto no son root / 22, cambia "por defecto" por los valores reales.

Luego espera a que la IA termine, normalmente entre 10 y 20 minutos. En algún momento aparecerá en tu ordenador una ventana para la contraseña; escribe ahí la contraseña del servidor una vez. **No pegues nunca la contraseña en el chat.** Al terminar, el acceso con contraseña queda desactivado y solo este ordenador puede entrar.

Si la IA no puede descargar el proyecto, [descarga el ZIP](https://github.com/rali-ai/airali-vps/archive/refs/heads/main.zip) tú mismo, descomprímelo y añade una línea al texto: "El proyecto ya está en: ruta de la carpeta".

Al terminar aparecerá en tu escritorio el archivo `my-server-tu-nombre-subscriptions-and-accounts-es.md` con:

- la **URL de suscripción de Clash** para ordenador y router, y la **URL de suscripción de Shadowrocket** para iPhone;
- la dirección, el usuario y la contraseña del panel 3x-ui;
- la dirección del panel de CLIProxyAPI, su clave de acceso, la dirección de la API y la clave de API.

<details>
<summary>¿Configuras servidores a menudo? Instálalo como skill y llámalo con una frase</summary>

Ejecútalo una vez en la terminal:

```bash
git clone https://github.com/rali-ai/airali-vps.git
mkdir -p ~/.claude/skills ~/.codex/skills
cp -R airali-vps/skills/airali-vps ~/.claude/skills/
cp -R airali-vps/skills/airali-vps ~/.codex/skills/
cp -R airali-vps/skills/xiaoxiaodong-computer ~/.claude/skills/
cp -R airali-vps/skills/xiaoxiaodong-computer ~/.codex/skills/
```

A partir de ahí, basta con decirle a la IA "usa airali-vps para configurar mi nuevo servidor" y ella te pedirá los datos. Para ajustar tu ordenador y sacar 100 puntos en el Chequeo de red de XXD, di "usa xiaoxiaodong-computer para ajustar mi ordenador y sacar 100 puntos" (en pruebas).

</details>

### 4. Importa la suscripción

- **Ordenador (recomendado: Clash Verge Rev)**: instala [Clash Verge Rev](https://github.com/clash-verge-rev/clash-verge-rev/releases), importa la URL de suscripción de Clash, elige el modo **Regla (Rule)** y activa el **modo TUN** (tarjeta de red virtual; instala el servicio cuando lo pida). Con solo el proxy del sistema, el WebRTC del navegador puede revelar tu IP real: consulta la [guía para corregir fugas de WebRTC](./docs/Clash-Verge-WebRTC泄露修复手册.md) (en chino, escrita para que un asistente de IA pueda seguirla paso a paso).
- **iPhone**: importa la URL de suscripción de Shadowrocket en Shadowrocket.
- **Router (OpenClash)**: la misma URL de suscripción de Clash funciona, así todos los dispositivos de casa usan la línea. Añádela en la suscripción de configuración (no subas el archivo YAML, o no verás el uso de datos y las reglas no se actualizarán solas), desactiva la conversión de suscripción en línea y usa el núcleo Meta.
- **Si ya usas v2rayN (Windows / Mac / Linux)**: funciona, pero solo como alternativa. Importa la URL de la fila «Shadowrocket (iPhone)» (no la de Clash), elige el enrutamiento «evitar China continental» y activa TUN contra las fugas de WebRTC. Esa suscripción solo trae los nodos, sin las reglas de IA ni de WeChat directo, así que en el ordenador seguimos recomendando Clash Verge Rev. Consulta la [guía de v2rayN](https://airali.me/en/howto/v2rayn/) (en inglés).

Después abre el Chequeo de red de XXD en <https://check.xiaoxiaodong.ai/?lang=es>. En unos quince segundos comprueba cuánto se parece tu conexión a la de un usuario local en Los Ángeles, sobre 100 puntos. Lo más importante es que no haya fugas: tanto «DNS no tiene fugas y se detecta su IP» como «WebRTC no tiene fugas y se detecta su IP» deben sumar puntos (WebRTC míralo en el ordenador).

> Este comprobador externo pertenece al autor original. Los 100 puntos se basan en un servidor DMIT/BandwagonHost de Los Ángeles. En otras regiones, comprueba DNS, WebRTC y la IP de salida real; no cambies la zona horaria solo para subir la puntuación.

<p align="center"><a href="https://check.xiaoxiaodong.ai/?lang=es"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/readme/check-es-dark.svg"><img src="docs/readme/check-es-light.svg" width="480" alt="Optional Los Angeles network check · upstream external site"></picture></a></p>

**¿No llegas a 100 puntos y no quieres ajustarlo tú? (en pruebas)** Si tienes Codex instalado en tu ordenador, envíale el texto de abajo. Primero revisará todo, te mostrará la lista de cambios y solo actuará cuando tú digas que sí: Codex cambia la zona horaria, el idioma principal del navegador y el IPv6 del sistema; los interruptores de Clash Verge y la ubicación los cambias tú (te dirá dónde pulsar); y al final confirma la puntuación en el Chequeo de red de XXD. Antes debes tener Clash Verge instalado y la suscripción importada.

```text
Ajusta este ordenador con el plan "airali VPS" para sacar 100 puntos en el Chequeo de red de XXD, por favor.

Plan: https://github.com/rali-ai/airali-vps
Primero descarga este proyecto en mi ordenador y lee entero skills/xiaoxiaodong-computer/SKILL.md.
Sigue sus pasos y reglas al pie de la letra y usa los scripts del proyecto para revisar y ajustar.
Antes de cambiar cualquier ajuste, dime primero la lista de cambios y espera a que diga que sí.
Si no puedes ejecutar comandos en mi ordenador, dímelo directamente y no me hagas escribir comandos uno por uno.
Háblame en español, por favor.
```

## Antes de viajar

- **Déjalo todo configurado y probado antes de salir.** En una red restringida, descargar el proyecto o incluso abrir herramientas de IA puede volverse mucho más difícil.
- Instala los clientes e importa las suscripciones en el móvil y en el ordenador, y comprueba que los dos nodos conectan.
- Si alguna red local no llega a tu servidor, prueba primero otra (wifi del hotel, datos móviles, otro operador). Si no funciona ninguna, lo más probable es que la IP del servidor esté bloqueada allí. Ningún cambio de configuración lo arregla: pide a tu proveedor una IP nueva.
- Usa la conexión solo tú y tu familia. No la compartas.

## Revisar el servidor más adelante

Envía esto a la IA (cambia `bwg` por tu nombre):

```text
Revisa mi servidor con el plan "airali VPS", por favor: ssh bwg

Plan: https://github.com/rali-ai/airali-vps
Descarga el proyecto y lee la parte "以后的复核和维护" (revisiones y
mantenimiento posteriores) de skills/airali-vps/SKILL.md.
Primero solo revisa, dime qué falló y por qué, y no arregles nada hasta que yo diga que sí.
No muestres contraseñas, URLs de suscripción ni claves en el chat. Háblame en español.
```

La documentación detallada ([solución de problemas](./skills/airali-vps/references/troubleshooting.md), [notas de diseño](./skills/airali-vps/references/design.md)) de momento solo está en chino; tu IA puede leerla por ti.

## Comentarios y sugerencias

For updates and feedback, visit the [airali-vps repository](https://github.com/rali-ai/airali-vps).


## Privacidad

- Este proyecto no contiene información de ningún servidor real.
- Las contraseñas, claves, URLs de suscripción y claves de API de cada servidor se generan de nuevo durante la configuración y solo se guardan en el servidor y en tu ordenador. La IA no las muestra en el chat.
- No publiques en ningún sitio tu archivo de acceso, las URLs de suscripción ni las claves, ni les hagas capturas.
- Para informar de un problema de seguridad, consulta [SECURITY.md](./SECURITY.md).

Que puedas conectarte, y a qué velocidad, también depende de la red local y de la ruta del servidor. Este proyecto se asegura de que el servidor quede bien configurado, pero no puede garantizar que una misma IP sea accesible desde todos los países y operadores.

## Licencia

[MIT](./LICENSE)
