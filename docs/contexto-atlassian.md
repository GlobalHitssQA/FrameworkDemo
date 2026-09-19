# Contexto Atlassian consolidado

============================================================
TECHNICAL EPIC ADTCL-2394
============================================================
ADTCL-2394 — Manejo del botón Back durante el proceso de digitalización de canales
Tipo: Technical Epic
Estado: Validation
Descripción: El player de TV debe integrar nuevas reglas para la navegación secundaria
Criterios de aceptación: * Al realizar la digitación antes de realizar el cambio automático del canal (antes de los 3 segundos), se cumplen los siguientes puntos:
** Se cancela la búsqueda de canal.
** Se ocultan los números ingresados al presionar "back"
** Se mantiene al usuario en la pantalla donde se realizó la digitalización.
FEATURES / TECHNICAL STORIES VÁLIDAS DE ADTCL-2394
ADTCL-2396 — Feature: Reproducción de canal en TV en vivo
Relación directa: child
Descripción: ```
# Esta Feature reemplaza la historia técnica con ID ADTCL-466:
# "Reproducción de canal en TV en vivo"
# Motivo: Se detallo la cancelación de la digitalización de un canal al dar back

Feature: Reproducción de canal en TV en vivo

    Scenario: Reproducción de canal por primera vez
        Given que es la primera vez que el usuario accede al entorno de TV en vivo
        When el usuario ingresa a TV en vivo
        Then se debe reproducir el canal configurado por default por la operación

    Scenario: Reproducción del último canal visto por el perfil
        Given que el usuario ya ha accedido previamente a TV en vivo
        And el perfil actual tiene un canal visto anteriormente
        When el usuario accede nuevamente a TV en vivo
        Then se debe reproducir el último canal visto por ese perfil

    Scenario: Navegación entre canales contratados usando CH+ o Derecha
        Given que el usuario está visualizando un canal
        When el usuario presiona CH+ o el botón derecha de acuerdo al botón disponible del control
        Then se debe cambiar al siguiente canal contratado
        And no se debe sintonizar un canal que no esté contratado

    Scenario: Navegación entre canales contratados usando CH- o Izquierda
        Given que el usuario está visualizando un canal
        When el usuario presiona CH- o el botón izquierda de acuerdo al botón disponible del control
        Then se debe cambiar al canal anterior contratado
        And no se debe sintonizar un canal que no esté contratado

    Scenario: Ingreso de dígitos para cambio de canal
        Given que el usuario está viendo TV en vivo
        And el control del dispositivo cuenta con teclado numérico
        When el usuario digita desde el RCU el primer dígito de un canal
        Then se debe ocultar el panel de metadata de eventos presentes
        And se deben mostrar en pantalla los dígitos ingresados en tiempo real

    Scenario: Cambio de canal sin ingresar la cantidad máxima de dígitos permitidos
        Given que el usuario está viendo TV en vivo
        And ingresa de dígitos para el cambio de canal
        When la cantidad de digitos ingresados es menor que la cantidad de máxima de dígitos pemitidos
        And transcurren 3 segundos sin ingresar otro dígito
        Then se debe cambiar automaticamente al canal indicado

    Scenario: Cancelar digitalización de canal
        Given el usuario realiza la digitación de un canal
        When el usuario presiona el botón "Back" del RCU
        And no han transcurrido los 3 segundos para el cambio automático del canal
        Then se debe cancelar la búsqueda de digitación de canal
        And se borran y ocultar los números digitados
        And mantener al usuario en la pantalla desde dónde inicio la acción.
```
KEYS VALIDAS DE JIRA PARA TECHNICAL STORY DE ADTCL-2394
ADTCL-2396
============================================================
TECHNICAL EPIC ADTCL-2323
============================================================
ADTCL-2323 — Alta de llaves de configuración en el dispositivo - Nuevo Player VOD - Panel de audio y subtitulos
Tipo: Technical Epic
Estado: Roll Out
Descripción: Alta de llaves de configuración en el dispositivo – Funcionalidad "Nuevo Player VOD - Panel audios y subtitulos"
Criterios de aceptación: # Las llaves de configuración necesarias se encuentran registradas en las *appKeys* de todos los dispositivos incluidos en el alcance del proyecto.
# Los textos y valores configurables pueden editarse desde la herramienta de administración sin requerir modificaciones en el código ni despliegues adicionales.
# Las configuraciones se reflejan correctamente en los dispositivos, manteniendo el formato y comportamiento definidos en el proyecto.
# Si alguna llave de configuración no existe o no es devuelta por el servicio, el sistema utiliza el valor por defecto definido en el código para mantener el comportamiento esperado del dispositivo.
# La incorporación de estas llaves no afecta otras funcionalidades o configuraciones existentes en la plataforma.
FEATURES / TECHNICAL STORIES VÁLIDAS DE ADTCL-2323
ADTCL-2324 — Feature: Registro de llaves de configuración en appKeys para el proyecto "Implementar nuevo Player VOD - Panel de audios y subtitulos"
Relación directa: child
Descripción: ```
Feature: Registro de llaves de configuración en appKeys para el proyecto "Implementar nuevo Player VOD - Panel de audios y subtitulos"

  Background:
    Given que la aplicación del proyecto "Implementar nuevo Player VOD" no dispone actualmente de las llaves requeridas
    And las herramientas de administración tienen capacidad para gestionar configuraciones dinámicas

  Scenario: Creación de llaves de configuración en appKeys
    When se registran las llaves necesarias en las appKeys del dispositivo
    Then dichas llaves deben estar disponibles para cada plataforma participante

  Scenario: Gestión dinámica de configuraciones
    Given que las llaves de configuración están registradas en las appKeys
    When un administrador modifica parámetros desde la herramienta de administración
    Then los cambios se aplican dinámicamente sin necesidad de modificar el código fuente

  Scenario: Reflejo correcto de configuraciones en dispositivos
    Given que existen configuraciones personalizadas registradas en appKeys
    When los dispositivos del proyecto cargan el proyecto "Implementar nuevo Player VOD - Panel de audios y subtitulos"
    Then las configuraciones deben reflejarse correctamente sin errores de carga ni problemas de formato

  Scenario: Validación de no regresión en funcionalidades
    When se habilita la configuración dinámica mediante las nuevas llaves
    Then otras funcionalidades y configuraciones no relacionadas no deben verse afectadas
```
KEYS VALIDAS DE JIRA PARA TECHNICAL STORY DE ADTCL-2323
ADTCL-2324
============================================================
TECHNICAL EPIC ADTCL-541
============================================================
ADTCL-541 — Incorporar nuevo Panel de Audio y Subtítulos
Tipo: Technical Epic
Estado: QA Validation
Descripción: Implementar un panel funcional y visualmente claro para audio y subtítulos que permita al usuario ver y seleccionar opciones activas en un entorno VOD, mejorando la experiencia de navegación y configuración.
Criterios de aceptación: # Asegurar que cuando el usuario acceda al Panel de Audio y Subtítulos pueda identificar el audio actual del contenido que está en reproducción.
# Asegurar que cuando el usuario acceda al Panel de Audio y Subtítulos pueda cambiar el audio del contenido que está en reproducción.
# Asegurar que cuando el usuario acceda al Panel de Audio y Subtítulos pueda identificar el subtítulo actual del contenido que está en reproducción.
# Asegurar que cuando el usuario acceda al Panel de Audio y Subtítulos pueda cambiar el subtítulo del contenido que está en reproducción.
# El cambio de Audio y Subtítulos se debe aplicar automáticamente al momento en que el usuario elija la opción deseada.
# El Panel de Audio y Subtítulos se debe visualizar con el diseño y características especificadas en los insumos de diseño de cada dispositivo.
FEATURES / TECHNICAL STORIES VÁLIDAS DE ADTCL-541
ADTCL-544 — Feature: Panel de Audio y Subtítulos de Control player tipo VOD para Contenido Unitario y Seriado
Relación directa: child
Descripción: ```
Feature: Panel de Audio y Subtítulos de Control player tipo VOD para Contenido Unitario y Seriado

  Rule: El Panel de Audio y Subtítulos se cierra cuando transcurren 2 minutos sin interacción del usuario. El tiempo debe ser configurable por operación.

  Scenario: Seleccionar botón "Audio y Subtitulos" en la botonera
    Given el Control Player se muestra activo en la pantalla del contenido
    When el usuario selecciona el botón "Audio y Subtítulos" de la Botonera del Control Player VOD
    Then se despliega el Panel de Audio y Subtítulos
    And se pausa la reproducción del contenido

  Scenario: Panel de Audio y Subtítulos
    Given se despliega el Panel de Audio y Subtítulos
    Then se muestra el Panel con elementos: Overlay, Titulo AUDIO, Opción de Audio Activa, Botones de Idiomas, Titulo SUBTITULOS, Opción de Subtítulos Activa, Botones de Idiomas, Icono Check, Icono Chevron

  Scenario: Nueva selección de Audio
    When selecciona una opción de Audio
    Then se debe aplicar automáticamente el cambio de audio
    And se identifica con un check la nueva opción seleccionada

  Scenario: Nueva selección de Subtitulos
    When el usuario selecciona una nueva opción de subtítulos
    Then se aplica el cambio automáticamente
    And se muestran los subtítulos encima del Panel

  Scenario: Desactivar subtítulos
    When el usuario selecciona la opción "Desactivados"
    Then no se deben mostrar los subtítulos en el reproductor

  Scenario: Cerrar Panel si no hay interacción
    When transcurre el tiempo configurado en audio_subtitle_panel_vod_config.displayDurationMinutes
    Then se cierra automáticamente el Panel de Audio y Subtitulos
    And se reanuda la reproducción
```
ADTCL-545 — Feature: Comportamiento del RCU para el Panel de Audio y Subtítulos en Contenido Unitario y Seriado
Relación directa: child
Descripción: ```
Feature: Comportamiento del RCU para el Panel de Audio y Subtítulos en Contenido Unitario y Seriado

    Scenario: Comportamiento del RCU
      Given se muestra el Panel de Audio y Subtítulos
      And el comportamiento del RCU es:
          | Flecha derecha del DPAD   | Desplaza el foco hacia la derecha   |
          | Flecha izquierda del DPAD | Desplaza el foco hacia la izquierda |
          | Botón OK del DPAD         | Selecciona el elemento en foco      |
          | Botón Back                | Cierra el Panel de Audio y Subtítulos, dejando al usuario en el reproductor |
```
ADTCL-546 — Feature: Implementación de la nueva llave de configuración "audio_subtitle_panel_vod_config" para Panel de Audio y Subtítulos en Control Player VOD
Relación directa: child
Descripción: ```
Feature: Implementación de la nueva llave de configuración "audio_subtitle_panel_vod_config" para Panel de Audio y Subtítulos en Control Player VOD

Scenario: Nuevo panel de audio/subtitulos habilitado
    Given se integró el parámetro "enable" a la llave "audio_subtitle_panel_vod_config"
    When el valor configurado en la llave "audio_subtitle_panel_vod_config.{region}.enable" es "true"
    Then se debe mostrar el panel de audio y subtitulos con la nueva experiencia

Scenario: Nuevo panel de audio/subtitulos deshabilitado
    When el valor configurado en "audio_subtitle_panel_vod_config.{region}.enable" es "false"
    Then se debe mostrar el panel de audio y subtitulos con la experiencia anterior

Scenario: Tiempo de visualización del Panel de Audio y Subtitulos
    Given la region obtenida de la API "/user/startheaderinfo"
    When recupera de "/apa/metadata" la llave "audio_subtitle_panel_vod_config" para la region
    Then se obtiene el tiempo de visualizacion del componente en pantalla en minutos

Scenario: Configuración no disponible en la apa/metadata
    When la API responde con error o sin datos de configuración
    Then la aplicación carga la configuración por defecto definida en el código
```
ADTCL-824 — Feature: Actualización en la selección de Stream Type para obtención de Manifest unificado en el panel de Audio y Subtitulos de contenidos VOD
Relación directa: child
Descripción: ```
Feature: Actualización en la selección de Stream Type para obtención de Manifest unificado en el panel de Audio y Subtitulos de contenidos VOD - ADT

  Rule: Sólo debe utilizarse la llave "supported_stream" como fallback legacy cuando los stream_types unificados no sean soportados por el contenido VOD

  Scenario: Establecer stream types default del aplicativo
    Then se debe considerar el stream_type "dashwv_ma_v2" como default

  Scenario: Envío de stream type default para obtener manifest unificado
    Then la aplicación debe enviar el stream type default para obtener el manifest unificado

  Scenario Outline: Fallback por stream type unificado no soportado
    When la respuesta tiene status 400 y error_code PLY_PLY_00001 o PLY_PLY_00009
    Then la aplicación recupera de memoria la llave "supported_stream"
    And realiza el llamado a player/getmedia con las reglas actuales

  Scenario: Manejo de pistas de audio y subtítulos desde manifest unificado "dashwv_ma_v2"
    Given el dispositivo consume player/getmedia solicitando el stream type "dashwv_ma_v2"
    When el servicio responde con status code 200
    Then para la construcción del panel se considera únicamente la información del manifest
    And cada pista de audio se obtiene de AdaptationSet con contentType="audio"
    And cada pista de subtítulos se obtiene de AdaptationSet con contentType="text"
```
KEYS VALIDAS DE JIRA PARA TECHNICAL STORY DE ADTCL-541
ADTCL-544, ADTCL-545, ADTCL-546, ADTCL-824
============================================================
TECHNICAL EPIC ADTCL-308
============================================================
ADTCL-308 — Validación por PIN para Grabaciones en los flujos de EPG
Tipo: Technical Epic
Estado: Integration
Descripción: Mostrar al usuario la pantalla para ingresar PIN de seguridad cuando intente realizar las siguientes acciones (Aplica para eventos bloqueados con temporalidad presente, pasado y futuro):

* Reproducir canal bloqueado
* Realizar grabaciones
* Cancelar grabaciones
* Añadir o quitar de favoritos

Una vez el usuario capture el PIN de seguridad en un canal, no se deberá solicitar nuevamente al realizar alguna acción, a menos que cambie de canal.

En caso de que el servicio de validación de PIN no esté disponible o presente un fallo técnico, se debe activar un flujo especial de contingencia.
Criterios de aceptación: # Visualización de la pantalla para ingresar PIN de seguridad al reproducir, grabar o cancelar grabaciones de eventos de canales bloqueados.
# Visualización de la pantalla para ingresar PIN de seguridad al añadir o eliminar canales a favoritos.
# Asegurar que no se solicite el PIN de seguridad al desbloquear un canal mientras el usuario se encuentre en el y no cambie de canal.
FEATURES / TECHNICAL STORIES VÁLIDAS DE ADTCL-308
ADTCL-309 — Feature 01: Alerta de Canal no disponible (TV en vivo)
Relación directa: child
Descripción: ```
Feature: Alerta de Canal no disponible (TV en vivo)

    Background: Usuario reproduce un canal en vivo
        Given el usuario está autentificado en la plataforma
        And se tiene cargada la llave de metadata "sensitive_channel_ratings"
        When el usuario ingresa a la tv en vivo
        And el usuario abre la guía de programación
        Then el usuario selecciona un evento en vivo

    Scenario: Canal con rating sensible (+18) y Alerta de canal no disponible en TV en vivo
        Given el usuario selecciona un evento en vivo
        When se ejecuta el API "/user/v2/controlpin/channels/check" utilizando el método GET
        And el API responde con un status code igual a "500" y code "SERVER_ERROR"
        And el rating_code del canal se encuentra en la lista de ratings sensibles
        Then se muestra pantalla "Alerta de canal no disponible" con elementos: Alerta (icono), Texto Informativo, etc.
        And no se permite la reproducción del canal

    Scenario Outline: Dirigirse a otro canal
        Given no se puede verificar si el canal tiene PIN parental
        When el usuario decide cambiar de canal con acciones disponibles
        Then se cambia de canal
```
ADTCL-310 — Feature 03: Notificación de alerta por fallo de validación de estado de Bloqueo
Relación directa: child
Descripción: ```
Feature: Notificación de alerta por fallo de validación de estado de Bloqueo

    Background: Selección de un evento que pertenece a un canal bloqueado
        Given el usuario está autentificado en la plataforma
        And se tiene cargada la llave de metadata "sensitive_channel_ratings"
        When el usuario entra a la tv en vivo y abre la guía de programación
        Then el usuario selecciona un evento

    Scenario: El usuario intenta iniciar una grabación del contenido y se muestra error
        Given el usuario selecciona la opción "Grabar programa" o "Cancelar grabación" desde el Panel de Más Información
        When se ejecuta el API "/user/v2/controlpin/channels/check" con GET
        And el API responde con status code 500 y code "SERVER_ERROR"
        And el rating_code del canal se encuentra en la lista de ratings sensibles
        Then se muestra notificación de "Alerta por fallo de validación de estado de Bloqueo" con elementos: Icono Alerta, Título 1 (No es posible verificar el control parental), Icono pipe, Título 2 (Intenta de nuevo más tarde)
        And no se permite iniciar con la grabación
        And se continua la reproducción del evento actual
```
OTRAS RELACIONADAS DE ADTCL-308 (SOLO CONTEXTO; NO USAR COMO TECHNICAL STORY)
QA-3354 — ADTCL |  | RELEASE | ADTCL-308 Validación por PIN para Grabaciones en los flujos de EPG
Relación directa: child
KEYS VALIDAS DE JIRA PARA TECHNICAL STORY DE ADTCL-308
ADTCL-309, ADTCL-310
============================================================
TECHNICAL EPIC ADTCL-141
============================================================
ADTCL-141 — Validación por PIN para Grabaciones en los flujos de EPG
Tipo: Technical Epic
Estado: Integration
Descripción: Mostrar al usuario la pantalla para ingresar PIN de seguridad cuando intente realizar las siguientes acciones (Aplica para eventos bloqueados con temporalidad presente, pasado y futuro):

* Reproducir canal bloqueado
* Realizar grabaciones
* Cancelar grabaciones
* Añadir o quitar de favoritos

Una vez el usuario capture el PIN de seguridad en un canal, no se deberá solicitar nuevamente al realizar alguna acción, a menos que cambie de canal.

En caso de que el servicio de validación de PIN no esté disponible o presente un fallo técnico, se debe activar un flujo especial de contingencia.
Criterios de aceptación: # Visualización de la pantalla para ingresar PIN de seguridad al reproducir, grabar o cancelar grabaciones de eventos de canales bloqueados.
# Visualización de la pantalla para ingresar PIN de seguridad al añadir o eliminar canales a favoritos.
# Asegurar que no se solicite el PIN de seguridad al desbloquear un canal mientras el usuario se encuentre en el y no cambie de canal.
FEATURES / TECHNICAL STORIES VÁLIDAS DE ADTCL-141
ADTCL-142 — Feature 01: Validar PIN de seguridad en eventos de canales bloqueados
Relación directa: child
Descripción: ```
Feature: Validar PIN de seguridad en eventos de canales bloqueados

    Background: Selección de un evento que pertenece a un canal bloqueado con PIN de seguridad
        Given el usuario está autentificado en la plataforma
        And el usuario ingresa a la pantalla principal de Claro Video
        Then el usuario ingresa a la tv en vivo
```
ADTCL-143 — Feature 02: Solicitar PIN de seguridad para grabar eventos Futuros de canales bloqueados
Relación directa: child
Descripción: ```
Feature: Solicitar PIN de seguridad para grabar eventos Futuros de canales bloqueados

    Background: El usuario selecciona un evento futuro
        Given el usuario está autentificado en la plataforma
        When el usuario ingresa a la pantalla principal de Claro Video
        And el usuario abre la guía de programación (EPG)
```
ADTCL-144 — Feature 03: Solicitar PIN de seguridad para grabar eventos Presentes de canales bloqueados (Desde inicio/Desde Ahora)
Relación directa: child
Descripción: ```
Feature: Solicitar PIN de seguridad para grabar eventos Presentes de canales bloqueados (Desde inicio/Desde Ahora)

    Background: Usuario reproduce un canal en vivo
        Given el usuario está autentificado en la plataforma
        And el usuario ingresa a la pantalla principal de Claro Video
```
ADTCL-145 — Feature 04: Solicitar PIN de seguridad para grabar Series / Episodios de eventos presentes en canales bloqueados
Relación directa: child
Descripción: ```
Feature: Solicitar PIN de seguridad para grabar Series / Episodios de eventos presentes en canales bloqueados

    Background: Validar que el usuario tenga los permisos para grabar
        Given el usuario está autentificado en la plataforma
        And el usuario ingresa a la pantalla principal de Claro Video
```
ADTCL-146 — Feature 05: Solicitar PIN de seguridad para cancelar grabación de Series / Episodios en canales bloqueados
Relación directa: child
Descripción: ```
Feature: Solicitar PIN de seguridad para cancelar grabación de Series / Episodios en canales bloqueados

    Background: Validar que el usuario tiene una grabación en proceso
        Given el usuario está autentificado en la plataforma
        And el usuario ingresa a la pantalla principal de Claro Video
```
ADTCL-147 — Feature 06: Solicitar PIN de seguridad para grabar eventos pasados de canales bloqueados
Relación directa: child
Descripción: ```
Feature: Solicitar PIN de seguridad para grabar eventos pasados de canales bloqueados

    Background: Validar que el usuario tenga los permisos para grabar un evento pasado
        Given el usuario está autentificado en la plataforma
        And el usuario ingresa a la pantalla principal de Claro Video
```
ADTCL-148 — Feature 07: Solicitar PIN de seguridad para cancelar la grabación en curso de un evento pasado
Relación directa: child
Descripción: ```
Feature: Solicitar PIN de seguridad para cancelar la grabación en curso de un evento pasado

    Background: Validar que el usuario tiene una grabación en proceso
        Given el usuario está autentificado en la plataforma
        And el usuario ingresa a la pantalla principal de Claro Video
```
ADTCL-149 — Feature 08: Solicitar PIN de seguridad para cancelar la grabación de un evento futuro
Relación directa: child
Descripción: ```
Feature: Solicitar PIN de seguridad para cancelar la grabación de un evento futuro

    Background: Validar que el usuario tiene una grabación en proceso
        Given el usuario está autentificado en la plataforma
        And el usuario ingresa a la pantalla principal de Claro Video
```
ADTCL-150 — Feature 09: Solicitar PIN de seguridad para cancelar la grabación en curso de un evento presente
Relación directa: child
Descripción: ```
Feature: Solicitar PIN de seguridad para cancelar la grabación en curso de un evento presente

    Background: Validar que el usuario tiene una grabación en proceso
        Given el usuario está autentificado en la plataforma
        And el usuario ingresa a la pantalla principal de Claro Video
```
ADTCL-151 — Feature 10: Solicitar PIN de seguridad para grabar series / episodios de eventos pasados en canales bloqueados
Relación directa: child
Descripción: ```
Feature: Solicitar PIN de seguridad para grabar Series / Episodios de eventos pasados en canales bloqueados

    Background: Validar que el usuario tenga los permisos para grabar
        Given el usuario está autentificado en la plataforma
        And el usuario ingresa a la pantalla principal de Claro Video
```
ADTCL-152 — Feature 11: Solicitar PIN de seguridad para grabar series / episodios de eventos futuros en canales bloqueados
Relación directa: child
Descripción: ```
Feature: Solicitar PIN de seguridad para grabar Series / Episodios de eventos futuros en canales bloqueados

    Background: Validar que el usuario tenga los permisos para grabar
        Given el usuario está autentificado en la plataforma
        And el usuario ingresa a la pantalla principal de Claro Video
```
ADTCL-153 — Feature 12: Solicitar PIN de seguridad para Añadir/Eliminar de favoritos un canal bloqueado (Tv en vivo)
Relación directa: child
Descripción: ```
Feature: Solicitar PIN de seguridad para Añadir/Eliminar de favoritos un canal bloqueado

    Background: Usuario ingresa a la TV en vivo
        Given el usuario está autentificado en la plataforma
        And el usuario ingresa a la pantalla principal de Claro Video
        Then el usuario ingresa a TV en vivo
```
ADTCL-154 — Feature 13: Alerta por Fallo de validación de estado (TV en vivo)
Relación directa: child
Descripción: ```
Feature: Alerta por Fallo de validación de estado (TV en vivo)

    Background: Usuario reproduce un canal en vivo
        Given el usuario está autentificado en la plataforma
        And el usuario ingresa a la pantalla principal de Claro Video
        And se tiene cargada la llave de metadata "sensitive_channel_ratings"
```
ADTCL-155 — Feature 14: Envio de notificación al desbloquear un canal
Relación directa: child
Descripción: ```
Feature: Envio de notificación al desbloquear un canal

Background: Selección de un evento que pertenece a un canal bloqueado
        Given el usuario está autentificado en la plataforma
        And el usuario ingresa a la pantalla principal de Claro Video
        When el usuario entra a la tv en vivo
```
ADTCL-156 — Feature 15: Visualización del estado de grabación de eventos en la EPG
Relación directa: child
Descripción: ```
Feature: Visualización del estado de grabación de eventos en la EPG

  Background: Construcción del estado indicador de grabación
```
ADTCL-157 — Feature 16: Llaves dinámicas de la pantalla de PIN para pantallas grandes
Relación directa: child
Descripción: ```
Feature: Llaves dinámicas de la pantalla de PIN para pantallas grandes

    Background: Selección de un evento que pertenece a un canal bloqueado con PIN de seguridad
        Given el usuario está autentificado en la plataforma
        When el usuario ingresa a la pantalla de TV en vivo
```
OTRAS RELACIONADAS DE ADTCL-141 (SOLO CONTEXTO; NO USAR COMO TECHNICAL STORY)
QA-3078 — FIRETV | 7.0.0.b4+ADTCL-141 | RELEASE | ADTCL-141 Validación por PIN para Grabaciones en los flujos de EPG
Relación directa: child
QA-3077 — (3)ADT/FTV | 7.0.0.b4+ADTCL-141 | RELEASE | ADTCL-141 Validación por PIN para Grabaciones en los flujos de EPG
Relación directa: child
KEYS VALIDAS DE JIRA PARA TECHNICAL STORY DE ADTCL-141
ADTCL-142, ADTCL-143, ADTCL-144, ADTCL-145, ADTCL-146, ADTCL-147, ADTCL-148, ADTCL-149, ADTCL-150, ADTCL-151, ADTCL-152, ADTCL-153, ADTCL-154, ADTCL-155, ADTCL-156, ADTCL-157