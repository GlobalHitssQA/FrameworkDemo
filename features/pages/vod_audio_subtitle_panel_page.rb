# frozen_string_literal: true

# Page Object: Panel de Audio y Subtítulos — Control Player VOD (Claro Video)
# Caso: QC-CP046 — Aplicación automática del cambio de audio al seleccionar una
# nueva opción de audio.
#
# NOTA DE PLATAFORMA Y LOCATORS:
# La plataforma (Web/Android/iOS) no fue declarada en los insumos. El driver se
# inyecta desde el step una vez configurado TEST_PLATFORM. Los locators reales no
# fueron provistos: se declaran PENDIENTES (nil) y no se fabrican. El gating de
# "no ejecutable" ocurre en los step definitions (require_platform!).
class VodAudioSubtitlePanelPage
  # Locators reales PENDIENTES de definición por plataforma. No inventar.
  LOCATORS = {
    vod_player_container: nil,   # TODO: locator real del reproductor VOD activo
    audio_subtitle_button: nil,  # TODO: locator real del botón "Audio y Subtítulos" de la botonera
    audio_subtitle_panel: nil,   # TODO: locator real del Panel de Audio y Subtítulos
    audio_section: nil,          # TODO: locator real de la sección AUDIO del panel
    audio_options: nil,          # TODO: locator real de la lista de opciones de audio
    active_audio_option: nil,    # TODO: locator/atributo real de la opción de audio activa (check)
    current_playback_audio: nil  # TODO: señal/atributo real del audio en reproducción (pista activa)
  }.freeze

  def initialize(driver)
    @driver = driver
  end

  # Verifica que hay un contenido VOD reproduciéndose.
  def playing_vod?
    @driver.displayed?(LOCATORS.fetch(:vod_player_container))
  end

  # Despliega el Panel de Audio y Subtítulos desde la botonera del Control Player.
  def open_audio_subtitle_panel
    @driver.click(LOCATORS.fetch(:audio_subtitle_button))
  end

  def panel_displayed?
    @driver.displayed?(LOCATORS.fetch(:audio_subtitle_panel))
  end

  # Lista de idiomas/etiquetas de las opciones de audio disponibles (orden real
  # observado en la UI renderizada, no el orden de una lista configurada).
  def available_audio_options
    @driver.texts(LOCATORS.fetch(:audio_options))
  end

  # Etiqueta de la opción de audio actualmente activa.
  def active_audio_option_label
    @driver.text(LOCATORS.fetch(:active_audio_option))
  end

  # Selecciona una opción de audio por su etiqueta dentro de la sección AUDIO.
  def select_audio_option(label)
    @driver.click_option_with_text(LOCATORS.fetch(:audio_section), label)
  end

  # Señal real de la pista de audio actualmente en reproducción tras el cambio.
  def current_playback_audio_label
    @driver.text(LOCATORS.fetch(:current_playback_audio))
  end
end
