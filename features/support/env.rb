# frozen_string_literal: true

# ============================================================================
# Soporte Cucumber — Claro Video (Gherkin + Ruby + Cucumber)
# ----------------------------------------------------------------------------
# Regla de plataforma:
# Los CASOS A AUTOMATIZAR de esta corrida (QC-CP016, QC-CP046, QC-CP098) NO
# declaran de forma explícita la plataforma/stack (Web, Android o iOS). Sólo
# indican aplicaciones funcionales ("Player de TV en vivo", "Control Player
# VOD", "TV en vivo"). Según las reglas de generación, la plataforma NO puede
# inferirse a partir de términos funcionales como "TV" o "Player", ni elegirse
# por defecto. Por lo tanto:
#   * NO se selecciona ni configura ningún driver (Selenium / Appium).
#   * NO se cargan dependencias específicas de plataforma.
#   * La plataforma debe declararse explícitamente en la variable de entorno
#     TEST_PLATFORM (web | android | ios) junto con su driver, capabilities/URL
#     y locators reales. Mientras esto no exista, los escenarios se marcan de
#     forma controlada como PENDIENTES (no ejecutables), nunca como falsos
#     positivos.
# ============================================================================

require 'rspec/expectations'

# Registrar los matchers de RSpec en el World de Cucumber (expect(...).to ...)
World(RSpec::Matchers)

# Page Objects de esta corrida. Cucumber no garantiza el require de archivos
# bajo features/pages, por lo que se cargan explícitamente aquí.
require_relative '../pages/live_tv_player_page'
require_relative '../pages/vod_audio_subtitle_panel_page'
require_relative '../pages/blocked_channel_pin_page'

# Módulo de soporte de plataforma y configuración por entorno.
module PlatformSupport
  SUPPORTED_PLATFORMS = %w[web android ios].freeze

  # Plataforma declarada explícitamente por configuración (nunca inferida).
  def declared_platform
    value = ENV['TEST_PLATFORM']
    value.nil? ? nil : value.strip.downcase
  end

  def platform_declared?
    SUPPORTED_PLATFORMS.include?(declared_platform)
  end

  # Marca de forma CONTROLADA el step actual como pendiente cuando la plataforma
  # aún no fue declarada. No es un raise incondicional: sólo aplica cuando falta
  # la configuración real de plataforma/driver requerida para ejecutar el paso.
  def require_platform!
    return if platform_declared?

    pending(
      'Configuración de plataforma PENDIENTE: los casos de esta corrida no ' \
      'declaran plataforma explícita. Defina TEST_PLATFORM (web|android|ios) y ' \
      'provea driver, capabilities/URL y locators reales. Sin esta configuración ' \
      'el escenario no es ejecutable.'
    )
  end

  # Devuelve el valor de una variable de entorno requerida o marca el step como
  # pendiente si no está disponible. No fabrica valores por defecto.
  def env_or_pending(var_name, description)
    value = ENV[var_name]
    if value.nil? || value.strip.empty?
      pending("Dato/config PENDIENTE: defina la variable de entorno #{var_name} (#{description}).")
    end
    value
  end

  # Espera explícita y acotada sobre una condición verificable. Evita sleeps
  # fijos como sustituto de sincronización. Devuelve true si la condición se
  # cumple dentro del timeout; false en caso contrario. No captura errores de
  # infraestructura: sólo la excepción específica esperada indicada por el caller.
  def wait_until(timeout_seconds: 10, interval_seconds: 0.25, rescue_error: nil)
    deadline = monotonic_now + timeout_seconds
    loop do
      begin
        return true if yield
      rescue => e
        raise e unless rescue_error && e.is_a?(rescue_error)
      end
      return false if monotonic_now >= deadline

      sleep(interval_seconds)
    end
  end

  # Espera acotada a que un estado NO deseado permanezca ausente tras confirmar
  # una señal positiva de fin de procesamiento (para validaciones negativas).
  def remains_absent?(timeout_seconds: 3, interval_seconds: 0.25)
    deadline = monotonic_now + timeout_seconds
    loop do
      return false if yield # el estado no deseado apareció
      return true if monotonic_now >= deadline

      sleep(interval_seconds)
    end
  end

  def monotonic_now
    Process.clock_gettime(Process::CLOCK_MONOTONIC)
  end
end

World(PlatformSupport)
