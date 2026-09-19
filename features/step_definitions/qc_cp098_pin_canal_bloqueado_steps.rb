# frozen_string_literal: true

# Steps del caso QC-CP098 — Reproducción del canal bloqueado tras ingresar el
# PIN de seguridad correcto (TV en vivo).

Given('el usuario intenta reproducir un canal bloqueado') do
  require_platform!
  @pin_page ||= BlockedChannelPinPage.new(@driver)

  # Identificador real del canal bloqueado bajo prueba (no se fabrica).
  @blocked_channel_id = env_or_pending(
    'CV_BLOCKED_CHANNEL_ID',
    'identificador real del canal bloqueado que se intenta reproducir'
  )

  # El intento de reproducción del canal bloqueado debe derivar en la solicitud de PIN.
  requested = wait_until(timeout_seconds: 10) { @pin_page.pin_screen_visible? }
  expect(requested).to be(true),
                       'El intento de reproducir el canal bloqueado no solicitó el PIN de seguridad'
end

Given('se muestra la pantalla para ingresar el PIN de seguridad') do
  @pin_page ||= BlockedChannelPinPage.new(@driver)
  visible = wait_until(timeout_seconds: 5) { @pin_page.pin_screen_visible? }
  expect(visible).to be(true), 'No se muestra la pantalla para ingresar el PIN de seguridad'
end

When('el usuario ingresa el PIN de seguridad correcto en la pantalla de ingreso de PIN') do
  # PIN de seguridad correcto provisto por configuración real (no se fabrica).
  @security_pin = env_or_pending(
    'CV_SECURITY_PIN',
    'PIN de seguridad correcto del usuario de prueba para desbloquear el canal'
  )
  @pin_page.enter_pin(@security_pin)
end

Then('el sistema acepta el PIN de seguridad ingresado') do
  # Señal positiva de aceptación: no se muestra el mensaje de PIN incorrecto.
  no_error = remains_absent?(timeout_seconds: 3) { @pin_page.pin_error_visible? }
  expect(no_error).to be(true), 'El sistema reportó el PIN de seguridad como incorrecto'
end

When('el usuario confirma el ingreso del PIN de seguridad') do
  @pin_page.confirm_pin
end

Then('el sistema desbloquea el canal') do
  # El desbloqueo se evidencia por el cierre de la pantalla de PIN sin error.
  dismissed = wait_until(timeout_seconds: 10) { @pin_page.pin_screen_dismissed? }
  expect(dismissed).to be(true), 'La pantalla de PIN no se cerró: el canal no fue desbloqueado'
  expect(@pin_page.pin_error_visible?).to be(false)
end

Then('el canal bloqueado se reproduce correctamente') do
  playing = wait_until(timeout_seconds: 10) { @pin_page.channel_playing? }
  expect(playing).to be(true), 'El canal desbloqueado no se está reproduciendo correctamente'
end
