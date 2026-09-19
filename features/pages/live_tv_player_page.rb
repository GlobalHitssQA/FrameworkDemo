# frozen_string_literal: true

# Page Object: Player de TV en vivo (Claro Video)
# Caso: QC-CP016 — Cancelación de la digitación de canal mediante Back antes del
# cambio automático.
#
# NOTA DE PLATAFORMA Y LOCATORS:
# La plataforma (Web/Android/iOS) no fue declarada en los insumos, por lo que el
# driver se inyecta desde el step (una vez configurado TEST_PLATFORM) y NO se
# presupone aquí ninguna librería concreta. Los locators reales no fueron
# provistos en los insumos: se declaran como PENDIENTES (nil) y no se fabrican.
# El gating de "no ejecutable" ocurre en los step definitions (require_platform!),
# por lo que estos métodos sólo se ejecutan cuando plataforma + locators reales
# están configurados.
class LiveTvPlayerPage
  # Locators reales PENDIENTES de definición por plataforma. No inventar.
  LOCATORS = {
    live_tv_container: nil,      # TODO: locator real del contenedor de TV en vivo
    channel_digits_overlay: nil, # TODO: locator real del overlay de dígitos ingresados
    current_channel_id: nil,     # TODO: locator/atributo real del identificador de canal en reproducción
    metadata_panel: nil          # TODO: locator real del panel de metadata de eventos presentes
  }.freeze

  def initialize(driver)
    @driver = driver
  end

  # Verifica que el entorno de TV en vivo está visible y reproduciendo.
  def viewing_live_tv?
    @driver.displayed?(LOCATORS.fetch(:live_tv_container))
  end

  # Identificador del canal actualmente en reproducción (para comparar antes/después).
  def current_channel_identifier
    @driver.text(LOCATORS.fetch(:current_channel_id))
  end

  # Ingresa uno o más dígitos de canal desde el control (RCU).
  def enter_channel_digits(digits)
    digits.each_char { |digit| @driver.press_key(digit) }
  end

  # Texto de los dígitos que se muestran en pantalla en tiempo real.
  def displayed_digits
    @driver.text(LOCATORS.fetch(:channel_digits_overlay))
  end

  def digits_overlay_visible?
    @driver.displayed?(LOCATORS.fetch(:channel_digits_overlay))
  end

  # Presiona el botón Back del control.
  def press_back
    @driver.press_key(:back)
  end
end
