{ ... }: {
  programs.fish = {
    shellAliases = {
      # 查看当前用户进程，按 CPU 排序
      psu = "ps -u $USER -o pid,ppid,stat,pcpu,pmem,comm,args --sort=-pcpu";

      # 查看所有进程，按 CPU 排序
      psa = "ps -eo pid,user,stat,pcpu,pmem,comm,args --sort=-pcpu";
    };

    functions = {
      # 文件 fzf 选择器，带 preview
      ff = ''
        fd --hidden --follow --exclude .git . | fzf \
          --preview 'if test -d {}; eza --tree --color=always {} | head -200; else bat --style=numbers --color=always --line-range=:200 {} 2>/dev/null; or file {}; end'
      '';

      # fzf 查看当前进程，preview 显示进程详细信息
      fps = ''
        set -l line (ps -eo pid,user,stat,pcpu,pmem,comm,args --sort=-pcpu | \
          fzf --header-lines=1 \
              --prompt="process> " \
              --preview 'ps -p {1} -o pid,ppid,user,stat,pcpu,pmem,lstart,etime,comm,args -ww')

        test -z "$line"; and return

        set -l pid (string split -n ' ' -- $line)[1]
        ps -p $pid -o pid,ppid,user,stat,pcpu,pmem,lstart,etime,comm,args -ww
      '';

      # 按关键字搜进程
      psg = ''
        if test (count $argv) -eq 0
          ps -eo pid,user,stat,pcpu,pmem,comm,args --sort=-pcpu
        else
          set -l query (string join ' ' -- $argv)
          ps -eo pid,user,stat,pcpu,pmem,comm,args --sort=-pcpu | grep -i -- "$query"
        end
      '';
    };
  };
}
