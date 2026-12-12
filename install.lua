-- Run with nvim -l install.lua on macOS, Linux or Windows.
local uv, fn = vim.uv, vim.fn
assert(fn.has("nvim-0.11.2") == 1 and jit, "Install Neovim >= 0.11.2 with LuaJIT")
assert(fn.executable("git") == 1, "Install Git and add it to PATH")
local url = "https://github.com/lixuan998/nvim-conf.git"
local cfg = fn.stdpath("config")
local parent = vim.fs.dirname(cfg)
local function run(argv, opts)
    local r = vim.system(argv, opts or { text = true }):wait()
    assert(r.code == 0, table.concat(argv, " ") .. "\n" .. (r.stderr or "") .. (r.stdout or ""))
    return vim.trim(r.stdout or "")
end
local function git(...)
    return run({ "git", "-C", cfg, ... })
end

assert(not uv.fs_lstat(cfg) or uv.fs_lstat(cfg).type == "directory", "Move the config symlink or file first: " .. cfg)
fn.mkdir(parent, "p")
vim.api.nvim_set_current_dir(parent)
local existing = uv.fs_stat(cfg) ~= nil
local managed = existing
    and uv.fs_stat(cfg .. "/.git")
    and vim.trim(vim.system({ "git", "-C", cfg, "config", "--get", "remote.origin.url" }):wait().stdout or "")
        == url
if managed then
    assert(git("status", "--porcelain") == "", "Commit or stash local changes first")
    assert(git("branch", "--show-current") == "main", "Switch to main first")
end
local stage = assert(uv.fs_mkdtemp(cfg .. "-install-XXXXXX"))
local backup = stage .. "/backup"
local new = stage .. "/new"
local function move(from, to)
    assert(uv.fs_rename(from, to))
end
print("Cloning " .. url)
run({ "git", "clone", "--branch", "main", url, new })
if managed then
    run({ "git", "-C", new, "merge-base", "--is-ancestor", git("rev-parse", "HEAD"), "HEAD" })
end
local lock = stage .. "/lazy-lock.json"
assert(uv.fs_copyfile(new .. "/lazy-lock.json", lock))
if existing then
    move(cfg, backup)
    print("Backup: " .. backup)
end
local installed = false
local ok, err = pcall(function()
    move(new, cfg)
    installed = true
    print("Installing LazyVim and checking plugin versions...")
    local function nvim(command)
        run({ vim.v.progpath, "--headless", "-i", "NONE", "-c", command, "-c", "qa!" }, {
            env = { NVIM_INSTALL_LOCK = lock },
            text = true,
            timeout = 900000,
        })
    end
    local check =
        [[lua local ok,err=pcall(function() require("config.install").verify() end); if not ok then io.stderr:write(tostring(err)); vim.cmd("cquit 1") end]]
    local valid = pcall(nvim, check)
    if not valid then
        print("Restoring pinned plugins...")
        assert(uv.fs_copyfile(cfg .. "/lazy-lock.json", lock))
        nvim("Lazy! restore")
        nvim(check)
    end
end)
if not ok then
    if installed then
        move(cfg, stage .. "/failed")
    end
    if existing then
        move(backup, cfg)
    end
    error("Install failed. Check " .. stage .. "\n" .. tostring(err))
end
fn.delete(lock)
if not existing then
    fn.delete(stage, "d")
end
print("LazyVim ready: " .. cfg)
