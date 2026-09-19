# frozen_string_literal: true

# Steps del caso QC-CP016 — Cancelación de la digitación de canal mediante Back
# antes del cambio automático (Player de TV en vivo).

Given('el usuario está viendo TV en vivo') do
  require_platform!
  @live_tv_page ||= LiveTvPlayerPage.new(@driver)

  # Precondición real: el usuario debe estar reproduciendo TV en vivo antes del When.
  viewing = wait_until(timeout_seconds: 10) { @live_tv_page.viewing_live_tv? }
  expect(viewing).to be(true), 'El usuario no se encuentra viendo TV en vivo'

  # Baseline del canal actual para verificar más tarde que NO hubo cambio.
  @channel_before_digitation = @live_tv_page.current_channel_identifier
  expect(@channel_before_digitation).not_to be_nil
  expect(@channel_before_digitation.to_s.strip).not_to be_empty
end

When('el usuario inicia la digitación de un canal ingresando uno o más dígitos desde el control') do
  require_platform!
  @live_tv_page ||= LiveTvPlayerPage.new(@driver)

  # Dígitos reales de digitación provistos por configuración de entorno (no se fabrican).
  @entered_digits = env_or_pending(
    'CV_LIVE_TV_CHANNEL_DIGITS',
    'secuencia de dígitos a digitar cuyo cambio automático aún no se ejecuta (p.ej. menor a los 3 segundos)'
  )
  @live_tv_page.enter_channel_digits(@entered_digits)
end

Then('se muestran en pantalla los dígitos ingresados') do
  visible = wait_until(timeout_seconds: 5) { @live_tv_page.digits_overlay_visible? }
  expect(visible).to be(true), 'No se muestra en pantalla el overlay de dígitos ingresados'
  expect(@live_tv_page.displayed_digits).to eq(@entered_digits)
end

When('el usuario presiona el botón Back del control antes de que se ejecute el cambio automático de canal') do
  # El Back debe ocurrir antes del cambio automático (los dígitos deben seguir visibles).
  expect(@live_tv_page.digits_overlay_visible?).to be(true),
                                                   'La digitación ya no está en curso: no es posible cancelar antes del cambio automático'
  @live_tv_page.press_back
end

Then('se cancela la búsqueda de digitación de canal y no se realiza el cambio de canal') do
  # Señal positiva de que el sistema procesó el Back: el overlay de dígitos desaparece.
  overlay_cleared = wait_until(timeout_seconds: 5) { !@live_tv_page.digits_overlay_visible? }
  expect(overlay_cleared).to be(true), 'Los dígitos digitados no se ocultaron tras presionar Back'

  # Validación negativa acotada: el canal NO debe cambiar respecto al baseline.
  no_channel_change = remains_absent?(timeout_seconds: 4) do
    @live_tv_page.current_channel_identifier != @channel_before_digitation
  end
  expect(no_channel_change).to be(true), 'Se produjo un cambio de canal pese a la cancelación con Back'
end

Then('el usuario permanece en el canal que estaba visualizando sin cambio de canal') do
  expect(@live_tv_page.viewing_live_tv?).to be(true)
  expect(@live_tv_page.current_channel_identifier).to eq(@channel_before_digitation)
end
