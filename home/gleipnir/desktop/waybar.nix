# Adapted from https://github.com/gaurav23b/simple-hyprland/tree/main/configs/waybar
{ pkgs, ... }:

let
  colors = {
    base = "rgba(28, 28, 42, 20)"; # A shade between original base and surface1
    text = "#cdd6f4";
    subtext0 = "#a6adc8";
    subtext1 = "#b5e8e0";
    lavender = "#b7b7e3";
    surface0 = "#11111b"; # Catppuccin Mocha Crust (darker)
    surface1 = "#24243600"; # Custom darker shade of original surface1
    overlay0 = "#6c7086";
    red = "#eba0ac";
    green = "#a6e3a1";
    blue = "#89b4fa";
    yellow = "#f9e2af";
    peach = "#fab387";
    black = "#11111b";
    bar = "#11111b";
    border = "#313244";
    dim = "#9399b2";
    gray = "#555869";
    darkGreen = "#99ffdd";
    darkYellow = "#ffcc66";
  };
in
{
  programs.waybar = {
    enable = true;
    package = pkgs.waybar;

    settings = {
      mainBar = {
        layer = "top";
        position = "bottom";
        mode = "dock";
        exclusive = false;
        start_hidden = true;
        passthrough = false;
        "gtk-layer-shell" = true;
        height = 30;

        modules-left = [ "niri/workspaces" ];
        modules-center = [ "niri/window" ];
        modules-right = [
          "tray"
          "clock"
        ];

        "niri/window" = {
          format = "󱄅 {}";
          separate-outputs = true;
          max-length = 60;
        };

        "niri/workspaces" = {
          "all-outputs" = false;
          format = "{icon}";
          "format-icons" = {
            "1" = "一";
            "2" = "二";
            "3" = "三";
            "4" = "四";
            "5" = "五";
            "6" = "六";
            "7" = "七";
            "8" = "八";
            "9" = "九";
            "10" = "十";
          };
        };

        tray = {
          "icon-size" = 13;
          spacing = 10;
        };

        clock = {
          format = "{:L%Y年%m月%d日 (%a) %H:%M}";
          interval = 1;
          rotate = 0;
          "tooltip-format" = "<tt>{calendar}</tt>";
          locale = "ja_JP.UTF-8";
        };
      };
    };

    style = ''
      * {
          border: none;
          border-radius: 0;
          font-family: JetBrainsMono Nerd Font, monospace;
          font-weight: bold;
          font-size: 13px;
          min-height: 0;
      }

      /* Solid dark bar: readable on any wallpaper */
      window#waybar {
          background: ${colors.bar};
          color: ${colors.text};
          border-top: 1px solid ${colors.border};
      }

      #workspaces {
          margin: 0 6px;
      }

      #workspaces button {
          padding: 0 8px;
          margin: 3px 2px;
          color: ${colors.dim};
          background: transparent;
          border-radius: 6px;
      }

      #workspaces button.active {
          color: ${colors.text};
      }

      #workspaces button.focused {
          color: ${colors.black};
          background: ${colors.text};
      }

      #workspaces button.urgent {
          color: ${colors.black};
          background: ${colors.red};
      }

      #workspaces button:hover {
          color: ${colors.black};
          background: ${colors.lavender};
      }

      #window {
          color: ${colors.text};
          padding: 0 12px;
      }

      #tray,
      #clock {
          padding: 0 12px;
          color: ${colors.text};
      }

      #tray > .passive {
          -gtk-icon-effect: dim;
      }
    '';
  };

  home.packages = with pkgs; [
    playerctl
    jq
  ];
}
