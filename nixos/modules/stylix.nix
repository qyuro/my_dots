{ pkgs, ... }:
{
  stylix = {
    enable = true;
    polarity = "dark";

    # base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-material-dark-hard.yaml";
    base16Scheme = "${pkgs.base16-schemes}/share/themes/kanagawa-dragon.yaml";

    # image = ../../pictures/a_sculpture_of_a_man_with_a_face_on_his_head.png;
    # image = ../../pictures/henriette_ronner-knip-kittens_game-1868-obelisk-art-history-1.jpg;
    image = ../../pictures/chainsaw_2.jpeg;
    autoEnable = true;
  };

}
