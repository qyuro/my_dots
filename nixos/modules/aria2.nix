{ pkgs, ... }:
{
  services.aria2 = {
    enable = true;
    rpcSecretFile = "/home/hxteher/Aria2/pass.txt"; # Указываем путь к файлу с секретом
    settings = {
      dir = "/home/hxteher/Aria2/";
      enable-rpc = true;
      max-concurrent-downloads = 5;
      # continue = true;
      # file-allocation = "falloc";
      # Убираем rpc-listen-all, чтобы не слушать все интерфейсы
      # rpc-listen-all = true;
    };
  };
  environment.systemPackages = [
    pkgs.ariang
  ];
}
