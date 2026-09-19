Feature: Reproducción de canal en TV en vivo
  Cancelación de la digitación de canal en TV en vivo cuando el usuario
  presiona Back antes de que se ejecute el cambio automático de canal.
  Epic técnica ADTCL-2394 / Historia técnica ADTCL-2396.

  Background:
    Given el usuario está autenticado en la plataforma
    And el usuario está viendo TV en vivo

  @PruebaGeneradaIA @QC-CP016
  Scenario: Cancelación de la digitación mediante Back antes del cambio automático
    When el usuario inicia la digitación de un canal ingresando uno o más dígitos desde el control
    Then se muestran en pantalla los dígitos ingresados
    When el usuario presiona el botón Back del control antes de que se ejecute el cambio automático de canal
    Then se cancela la búsqueda de digitación de canal y no se realiza el cambio de canal
    And el usuario permanece en el canal que estaba visualizando sin cambio de canal
