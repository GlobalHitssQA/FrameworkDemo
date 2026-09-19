# frozen_string_literal: true

# Steps comunes a los casos de esta corrida (QC-CP016, QC-CP098).
# La verificación de sesión usa una señal REAL de autenticación (token/cookie de
# sesión), no la visibilidad del player ni de una pantalla destino.

Given('el usuario está autenticado en la plataforma') do
  # Plataforma no declarada en los insumos -> el paso queda pendiente de forma
  # controlada hasta configurar TEST_PLATFORM + driver + locators reales.
  require_platform!

  # Señal propia de sesión: token/cookie de sesión válido del usuario de prueba.
  # Debe provenir de configuración real (no se fabrica).
  session_token = env_or_pending(
    'CLAROVIDEO_SESSION_TOKEN',
    'token/cookie de sesión válido del usuario de prueba autenticado'
  )

  # Verificación efectiva de que la sesión está activa para ese mismo usuario.
  # Distingue "autenticado" de "no fue posible determinar la sesión".
  authenticated = wait_until(timeout_seconds: 10) do
    @session_authenticated = @driver.session_authenticated?(session_token)
    @session_authenticated == true
  end

  expect(authenticated).to be(true),
                           'No fue posible verificar una sesión autenticada válida para el usuario de prueba'
end
