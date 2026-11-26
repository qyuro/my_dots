{
  programs.fish = {
    enable = true;
    # shellInit = ''
    # fish_add_path $HOME/.cargo/bin
    # fish_add_path $HOME/.rustup/
    # '';
    functions = {
      dp = {
        body = ''
          xdg-open "https://chat.deepseek.com/" &
        '';
      };
      dpc = {
        body = ''
          etsid xdg-open "https://chat.deepseek.com/" >/dev/null 2>&1 &
          disown (jobs -p)
          exit
        '';
      };
    };
  };
  programs.starship = {
    enable = true;
    # Автоматически интегрировать с fish (поскольку ранее вы использовали fish)
    enableFishIntegration = true;
  };
}
