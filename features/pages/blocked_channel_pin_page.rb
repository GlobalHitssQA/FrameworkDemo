# frozen_string_literal: true

# Page Object: Ingreso de PIN de seguridad para canal bloqueado (TV en vivo)
# Caso: QC-CP098 — Reproducción del canal bloqueado tras ingresar el PIN de
# seguridad correcto.
#
# NOTA DE PLATAFORMA Y LOCATORS:
# La plataforma (Web/Android/iOS) no fue declarada en los insumos. El driver se
# inyecta desde el step una vez configurado TEST_PLATFORM. Los locators reales y
# el PIN de seguridad no fueron provistos: se declaran PENDIENTES (locators nil;
# el PIN debe venir de una variable de entorno real) y no se fabrican. El gating
# de "no ejecutable" ocurre en los step definitions (require_platform!).
class BlockedChannelPinPage
  # Locators reales PENDIENTES de definición por plataforma. No inventar.
  LOCATORS = {
    pin_screen: nil,        # TODO: locator real de la pantalla de ingreso de PIN
    pin_input: nil,         # TODO: locator real del campo/teclado de captura del PIN
    pin_confirm_button: nil, # TODO: locator real del botón de confirmación del PIN
    pin_error_message: nil, # TODO: locator real del mensaje de PIN incorrecto (estado no deseado)
    live_tv_player: nil,    # TODO: locator real del reproductor de TV en vivo (canal desbloqueado)
    playback_indicator: nil # TODO: señal real de reproducción activa del canal
  }.freeze

  def initialize(driver)
    @driver = driver
  end

  # Verifica que la pantalla para ingresar el PIN de seguridad está visible.
  def pin_screen_visible?
    @driver.displayed?(LOCATORS.fetch(:pin_screen))
  end

  # Ingresa el PIN de seguridad (valor real provisto por configuración de entorno).
  def enter_pin(pin)
    @driver.type(LOCATORS.fetch(:pin_input), pin)
  end

  # Confirma el ingreso del PIN.
  def confirm_pin
    @driver.click(LOCATORS.fetch(:pin_confirm_button))
  end

  # Indica si se muestra un mensaje de PIN incorrecto (estado no deseado).
  def pin_error_visible?
    @driver.displayed?(LOCATORS.fetch(:pin_error_message))
  end

  # La pantalla de PIN ya no está presente (fue aceptado / cerrado).
  def pin_screen_dismissed?
    !@driver.displayed?(LOCATORS.fetch(:pin_screen))
  end

  # El canal desbloqueado se está reproduciendo.
  def channel_playing?
    @driver.displayed?(LOCATORS.fetch(:live_tv_player)) &&
      @driver.active?(LOCATORS.fetch(:playback_indicator))
  end
end
