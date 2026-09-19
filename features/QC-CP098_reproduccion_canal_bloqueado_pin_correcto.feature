Feature: Alerta de Canal no disponible (TV en vivo)
  Reproducción de un canal bloqueado en TV en vivo cuando el usuario ingresa el
  PIN de seguridad correcto en la pantalla de ingreso de PIN.
  Epic técnica ADTCL-308 / Historia técnica ADTCL-309.

  Background:
    Given el usuario está autenticado en la plataforma
    And el usuario intenta reproducir un canal bloqueado
    And se muestra la pantalla para ingresar el PIN de seguridad

  @PruebaGeneradaIA @QC-CP098
  Scenario: Reproducción del canal bloqueado tras ingresar el PIN de seguridad correcto
    When el usuario ingresa el PIN de seguridad correcto en la pantalla de ingreso de PIN
    Then el sistema acepta el PIN de seguridad ingresado
    When el usuario confirma el ingreso del PIN de seguridad
    Then el sistema desbloquea el canal
    And el canal bloqueado se reproduce correctamente
