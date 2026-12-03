{ ... }:

{
  programs.newsboat = {
    enable = true;
    extraConfig = ''
      unbind-key h
      unbind-key j
      unbind-key k
      unbind-key l
      unbind-key g
      unbind-key G

      bind-key h quit
      bind-key j down
      bind-key k up
      bind-key l open
      bind-key g home
      bind-key G end

      confirm-mark-feed-read no
    '';
  };

  programs.bash.shellAliases.newsboat = "newsboat --url-file=\"$HOME\"/notes/wiki/urls";
}
