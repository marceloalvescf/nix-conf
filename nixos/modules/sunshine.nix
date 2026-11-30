{ ... }:

{
  services.sunshine = {
    enable = true;
    autoStart = true;

    # DRM/KMS capture — required on KDE Wayland (no X11).
    capSysAdmin = true;

    openFirewall = true;

    # Declaring settings makes the service read this file instead of
    # ~/.config/sunshine/sunshine.conf, so the web UI cannot save settings.
    settings = {
      # Autodetect also probes the Remote Desktop portal, which blocks startup
      # on a permission dialog whenever its restore token is not accepted.
      capture = "kms";
      # The Vulkan encoder is picked first and streams a black picture from
      # the 10-bit DCC scanout buffer of the RX 7600.
      encoder = "vaapi";
      stream_audio = "disabled";
    };
  };

  # The upstream sunshine module still sets the obsolete avahi.publish options
  # (mkDefault) for Moonlight discovery; null them and use the settings form.
  services.avahi = {
    publish = {
      enable = null;
      userServices = null;
    };
    settings.publish = {
      disable-publishing = false;
      disable-user-service-publishing = false;
      publish-addresses = true;
    };
  };
}
