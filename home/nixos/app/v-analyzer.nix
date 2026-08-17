{ pkgs, ... }: {
  programs.v-analyzer = {
    enable = true;
    settings = {
      enable_semantic_tokens = "full";
      inlay_hints = {
        enable = true;
      };
      code_lens = {
        enable = true;
      };
    };
  };
}
