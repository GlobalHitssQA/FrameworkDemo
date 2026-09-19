Feature: Panel de Audio y Subtítulos de Control player tipo VOD para Contenido Unitario y Seriado
  Aplicación automática del cambio de audio cuando el usuario selecciona una
  nueva opción de audio en el Panel de Audio y Subtítulos durante la
  reproducción de un contenido VOD.
  Epic técnica ADTCL-541 / Historia técnica ADTCL-544.

  Background:
    Given el usuario se encuentra reproduciendo un contenido VOD con varias opciones de audio disponibles

  @PruebaGeneradaIA @QC-CP046
  Scenario: Aplicación automática del cambio de audio al seleccionar una nueva opción
    When el usuario despliega el Panel de Audio y Subtítulos durante la reproducción del contenido
    Then el Panel muestra las opciones de audio disponibles
    When el usuario selecciona una opción de audio distinta a la activa en la sección de AUDIO
    Then el sistema aplica automáticamente el cambio de audio sin requerir confirmación adicional
    And el audio reproducido corresponde a la nueva opción de audio seleccionada
