{
  pkgs,
  lib,
  ...
}: let
  pulse = pkgs.writeShellScript "inhibitor-pulse.sh" ''
    ${lib.getExe' pkgs.wireplumber "wpctl"} status | ${lib.getExe' pkgs.gnugrep "grep"} active && exit 1 || exit 0
  '';

  lock = pkgs.writeShellScript "lock.sh" ''
    # If pulse says something is playing, don't lock
    ${pulse} || exit 1

    # Start lock screen
    ${lib.getExe' pkgs.procps "pidof"} hyprlock || ${lib.getExe pkgs.hyprlock} --grace 10
  '';

  ac = pkgs.writeShellScript "inhibitor-ac.sh" ''
    ${lib.getExe' pkgs.gnugrep "grep"} 1 /sys/class/power_supply/AC/online && exit 1 || exit 0
  '';

  dim_screen = pkgs.writeShellScript "dim_screen.sh" ''
    # If pulseaudio says something is playing, don't dim
    ${pulse} || exit 1

    # Skip AC check for longer timeout periods
    if [[ $* != *--always* ]]; then
        # If on AC power, don't dim
        ${ac} || exit 1
    fi

    # Save current brightness state
    ${lib.getExe pkgs.brightnessctl} -qs

    # Set 5% as new brightness
    ${lib.getExe pkgs.brightnessctl} -q set 5%

    # Turn off keyboard backlight
    ${lib.getExe pkgs.brightnessctl} s -q -d 'tpacpi::kbd_backlight' 0
  '';

  brighten_screen = pkgs.writeShellScript "brighten_screen.sh" ''
    # Restore previous brightness
    ${lib.getExe pkgs.brightnessctl} -qr

    # Turn on keyboard backlight
    ${lib.getExe pkgs.brightnessctl} s -q -d 'tpacpi::kbd_backlight' 1
  '';

  outputs_off = pkgs.writeShellScript "outputs_off.sh" ''
    # Skip AC check for longer timeout periods
    if [[ $* != *--always* ]]; then
        # If on AC power, don't turn off monitor
        ${ac} || exit 1
    fi

    # If pulse says something is playing, don't turn off monitor
    ${pulse} || exit 1

    # Turn off monitor
    ${lib.getExe' pkgs.hyprland "hyprctl"} "dispatch" "dpms off"
  '';

  outputs_on = pkgs.writeShellScript "outputs_on.sh" ''
    # Turn on monitor
    ${lib.getExe' pkgs.hyprland "hyprctl"} "dispatch" "dpms on"
  '';

  suspend = pkgs.writeShellScript "suspend.sh" ''
    # Skip AC check for longer timeout periods
    if [[ $* != *--always* ]]; then
        # If on AC power, don't suspend
        ${ac} || exit 1
    fi

    # If pulse says something is playing, don't suspend
    ${pulse} || exit 1

    # Suspend
    ${lib.getExe' pkgs.systemd "systemctl"} suspend-then-hibernate
  '';
in {
  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = lock + "";
        ignore_dbus_inhibit = false; # whether to ignore dbus-sent idle-inhibit requests (used by e.g. firefox or steam)
        ignore_systemd_inhibit = false; # whether to ignore systemd-inhibit --what=idle inhibitors
      };

      listener = [
        {
          timeout = 60;
          on-timeout = "" + dim_screen;
          on-resume = "${brighten_screen}";
        }
        {
          timeout = 120;
          on-timeout = "${dim_screen} --always";
          on-resume = "${brighten_screen}";
        }
        {
          timeout = 180;
          on-timeout = "" + lock;
        }
        {
          timeout = 300;
          on-timeout = "" + outputs_off;
          on-resume = "${outputs_on}";
        }
        {
          timeout = 600;
          on-timeout = "${outputs_off} --always";
          on-resume = "${outputs_on}";
        }
        {
          timeout = 420;
          on-timeout = "" + suspend;
        }
        {
          timeout = 840;
          on-timeout = "${suspend} --always";
        }
      ];
    };
  };
}
