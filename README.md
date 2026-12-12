# nvim-conf

个人 LazyVim 配置。已在 macOS、Neovim 0.12.6 上测试。保留 4 空格缩进、Tokyo Night、原生标记与书签、Remote SSH，以及 Rust、Go、C/C++ 开发配置。

## 首次安装

建议使用 Neovim 0.12.6、Git、curl、unzip、tar、C 编译器、make、ripgrep、fd 和 tree-sitter CLI。部分 Mason 工具还需要 Node.js/npm 和 Go。终端建议使用 Nerd Font。

在 macOS 或 Linux 执行以下命令。若目标目录已有配置，先退出 Neovim 并自行备份。git clone 会拒绝覆盖非空目录。

```sh
dir="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
git clone --branch main https://github.com/lixuan998/nvim-conf.git "$dir" &&
  nvim --headless "+Lazy! restore" +qa
```

打开 nvim，等待 Mason 和 Treesitter 完成安装。执行 `:checkhealth lazy`、`:Mason` 检查依赖。进入项目打开源文件，通过 `:LspInfo` 确认语言服务连接，再按 Space s s 查看符号。

## 同步

在其他设备上关闭编辑器，执行以下命令，再重新打开。

```sh
git -C "${XDG_CONFIG_HOME:-$HOME/.config}/nvim" pull --ff-only &&
  nvim --headless "+Lazy! restore" +qa
```

修改配置后检查 git status 和 git diff，提交修改并 git push。主动升级插件时使用 `:Lazy update`，验证后一起提交 lazy-lock.json 和有变化的 lazyvim.json。锁文件固定插件提交，Mason 工具、解析器和外部程序需分别安装。

## 设备差异

- Rust 使用 rustup 安装工具链后运行 `rustup component add rust-analyzer rust-src`。Go 需要 go。嵌入式 C/C++ 需要项目的 compile_commands.json，将可信的 arm-none-eabi-gcc 和 arm-none-eabi-g++ 加入 PATH，clangd 会查询其系统头文件。
- 本地 macOS 使用 pbcopy，SSH 使用 OSC 52，其他本地环境由 Neovim 检测剪贴板。Wayland 可安装 wl-clipboard，X11 可安装 xclip。内置终端优先使用 zsh。
- Codex 需单独安装并执行 `codex login`。检测到 CLI 后默认自动补全，会将相关代码上下文发送给 Codex。可用 Space a T 切换，Space a a 打开 Sidekick。
- Remote SSH 使用各设备自己的 SSH 配置和密钥。Space r 查看命令。会话、密钥、登录凭据和书签数据不随配置同步。
- LazyMusic 需要另装 ~/.local/share/lazymusic/nvim 和 lazymusic 可执行文件。缺失时跳过。安装程序若重写 lua/plugins/lazymusic.lua，提交前检查是否引入了绝对路径。
- Space m 下用 t 切换、c 清除、f 查找。m/M 分别代表局部和全局标记，b 代表书签。Ctrl+Shift+h/j/k/l 调整窗口，需终端支持区分组合键。
