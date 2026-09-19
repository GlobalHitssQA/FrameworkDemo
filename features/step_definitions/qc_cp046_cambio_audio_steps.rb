# frozen_string_literal: true

# Steps del caso QC-CP046 — Aplicación automática del cambio de audio al
# seleccionar una nueva opción en el Panel de Audio y Subtítulos (Control Player VOD).

Given('el usuario se encuentra reproduciendo un contenido VOD con varias opciones de audio disponibles') do
  require_platform!
  @vod_panel_page ||= VodAudioSubtitlePanelPage.new(@driver)

  # Precondición real: reproducción VOD activa antes del When.
  playing = wait_until(timeout_seconds: 10) { @vod_panel_page.playing_vod? }
  expect(playing).to be(true), 'No hay un contenido VOD en reproducción'
end

When('el usuario despliega el Panel de Audio y Subtítulos durante la reproducción del contenido') do
  require_platform!
  @vod_panel_page ||= VodAudioSubtitlePanelPage.new(@driver)
  @vod_panel_page.open_audio_subtitle_panel

  displayed = wait_until(timeout_seconds: 5) { @vod_panel_page.panel_displayed? }
  expect(displayed).to be(true), 'No se desplegó el Panel de Audio y Subtítulos'
end

Then('el Panel muestra las opciones de audio disponibles') do
  options = @vod_panel_page.available_audio_options
  expect(options).to be_a(Array)
  # Precondición del caso: deben existir VARIAS opciones de audio.
  expect(options.length).to be >= 2,
                            'El Panel no presenta varias opciones de audio disponibles'

  # Baseline de la opción activa para verificar el cambio efectivo posteriormente.
  @active_audio_before = @vod_panel_page.active_audio_option_label
  expect(@active_audio_before).not_to be_nil
end

When('el usuario selecciona una opción de audio distinta a la activa en la sección de AUDIO') do
  options = @vod_panel_page.available_audio_options
  @target_audio_option = options.find { |opt| opt != @active_audio_before }
  expect(@target_audio_option).not_to be_nil,
                                       'No existe una opción de audio distinta a la activa para seleccionar'

  @vod_panel_page.select_audio_option(@target_audio_option)
end

Then('el sistema aplica automáticamente el cambio de audio sin requerir confirmación adicional') do
  # El cambio se aplica automáticamente: la nueva opción queda marcada como activa
  # sin ningún paso de confirmación adicional.
  applied = wait_until(timeout_seconds: 5) do
    @vod_panel_page.active_audio_option_label == @target_audio_option
  end
  expect(applied).to be(true),
                     'El cambio de audio no se aplicó automáticamente sobre la opción seleccionada'
end

Then('el audio reproducido corresponde a la nueva opción de audio seleccionada') do
  matches = wait_until(timeout_seconds: 5) do
    @vod_panel_page.current_playback_audio_label == @target_audio_option
  end
  expect(matches).to be(true),
                     'El audio en reproducción no corresponde a la nueva opción de audio seleccionada'
end
