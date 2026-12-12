# nvim-conf

个人 LazyVim 配置。已在 macOS、Neovim 0.12.6 上测试。保留 4 空格缩进、Tokyo Night、原生标记与书签、Remote SSH，以及 Rust、Go、C/C++ 开发配置。

## 安装 LazyVim 和个人配置

这套配置基于 [LazyVim](https://github.com/LazyVim/LazyVim)。**必须安装 LazyVim，以下脚本会自动完成安装。** 首次启动时，`lua/config/lazy.lua` 会下载插件管理器 lazy.nvim，再由它安装 LazyVim、`lazyvim.json` 启用的扩展和个人插件。无需另外克隆 LazyVim/starter。

先安装带 LuaJIT 的 Neovim 0.11.2 或更高版本（建议 0.12.6）、Git 2.19+，确保终端能运行 `nvim` 和 `git` 并访问 GitHub。准备好 C 编译器和 tree-sitter CLI 用于编译解析器。搜索建议安装 ripgrep、fd，部分 Mason 工具需要 curl、unzip、tar、make、Node.js/npm 或 Go。建议使用 Nerd Font。

### 一键应用

退出所有 Neovim 实例。下载仓库中的 `install.lua` 后，在文件所在目录运行下方命令。macOS、Linux、Windows 使用相同入口，无需单独安装 Lua。

```sh
nvim -l install.lua
```

公开仓库也可以直接使用以下命令下载并执行脚本。私有仓库请通过已登录的 GitHub 下载脚本，并确保 Git 有读取权限。

**macOS / Linux**

```sh
( f=$(mktemp) || exit 1; trap 'rm -f "$f"' EXIT; curl -fsSL https://raw.githubusercontent.com/lixuan998/nvim-conf/main/install.lua -o "$f" && nvim -l "$f" )
```

**Windows PowerShell**

```powershell
$f = [IO.Path]::GetTempFileName()
try {
    Invoke-WebRequest -UseBasicParsing -Uri 'https://raw.githubusercontent.com/lixuan998/nvim-conf/main/install.lua' -OutFile $f -ErrorAction Stop
    nvim -l $f
    if ($LASTEXITCODE -ne 0) { throw 'LazyVim installation failed' }
} finally { Remove-Item -LiteralPath $f -Force }
```

脚本读取 Neovim 的 `stdpath("config")`，遵循 XDG_CONFIG_HOME 和 NVIM_APPNAME。默认路径如下。

| 系统 | 配置目录 |
| --- | --- |
| macOS / Linux | `~/.config/nvim` |
| Windows | `%LOCALAPPDATA%\nvim` |

脚本先克隆 main，再将已有配置整体移到同级的 `nvim-install-随机字符/backup`。若已有配置指向本仓库的 HTTPS 地址，脚本会检查工作区和分支，遇到未提交修改或未推送提交时停止。符号链接需自行处理。插件校验失败会尝试按锁文件恢复，仍失败则还原原配置目录。插件数据目录和 Mason 工具不在备份范围内。

看到 `LazyVim ready` 后启动 nvim，等待 Mason 和 Treesitter 完成安装。用 `:Lazy` 检查 LazyVim，运行 `:checkhealth lazy` 和 `:Mason` 检查依赖。打开项目源文件后，用 `:LspInfo` 检查语言服务，再按 Space s s 查看符号。

## 后续同步

关闭 Neovim 后，在现有配置目录运行以下命令。Git 拉取成功后再执行第二行。

```sh
git pull --ff-only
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
