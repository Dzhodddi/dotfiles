# dotfiles

Each folder is a package laid out like `$HOME` (GNU Stow layout).

```bash
./install.sh          # link all packages
./install.sh nvim     # link one package
```

Existing files are moved to `<name>.bak-<timestamp>` before linking.
With [GNU Stow](https://www.gnu.org/software/stow/) installed, `stow nvim` does the same.

## nvim

Requires Neovim 0.12+ (uses the built-in `vim.pack` plugin manager), `git`, a C compiler
(treesitter parsers), `ripgrep` (live grep) and a Nerd Font.

| Task | How |
| --- | --- |
| Update plugins | `:lua vim.pack.update()` then `:w` to apply, `:q` to cancel |
| Remove a plugin | delete it from `lua/plugins/init.lua`, then `:lua vim.pack.del({ "name" })` |
| Install a language server | `:Mason` (installed servers start automatically) |
| Parser for a new language | add it to `lua/plugins/treesitter.lua` |

Commit `nvim-pack-lock.json`: it pins the exact plugin revisions.

### Shortcuts

Leader is `Space`. Press it and wait to see every mapping (which-key).

**General**

| Key | Action |
| --- | --- |
| `<leader>w` / `<leader>q` | Save / quit window |
| `Esc` | Clear search highlight |
| `C-h/j/k/l` | Move between windows |
| `[b` / `]b`, `<leader>bd` | Prev / next buffer, delete buffer |
| `C-d` / `C-u` | Half page down / up (centered) |
| `J` / `K` (visual) | Move selection down / up |
| `<` / `>` (visual) | Indent and keep selection |
| `gcc`, `gc` (visual) | Toggle comment |
| `<leader>?` | Keymaps for current buffer |

**Find (Telescope)**

| Key | Action |
| --- | --- |
| `<leader><leader>`, `<leader>fb` | Open buffers |
| `<leader>ff` | Files |
| `<leader>fg` | Grep in project |
| `<leader>fw` | Grep word under cursor |
| `<leader>/` | Search in current buffer |
| `<leader>fr` | Recent files |
| `<leader>fd` | Diagnostics |
| `<leader>fh` / `<leader>fk` | Help pages / keymaps |
| `<leader>fs` | Resume last search |

Inside the picker: `C-n`/`C-p` move, `Enter` open, `C-x`/`C-v` open in split/vsplit, `Esc` close.

**Files (Oil)**

| Key | Action |
| --- | --- |
| `-` | Open parent directory (press again to go up) |
| `Enter` | Open file / directory |
| edit text + `:w` | Rename, create, delete, move files |
| `g?` | Oil help |

**Code (LSP)**

| Key | Action |
| --- | --- |
| `K` | Hover docs |
| `gd` / `gD` | Definition / declaration |
| `grr`, `<leader>cR` | References |
| `gri` / `grt` | Implementation / type definition |
| `grn`, `<leader>cr` | Rename |
| `gra`, `<leader>ca` | Code action |
| `<leader>cf` | Format buffer |
| `gO`, `<leader>cs` / `<leader>cS` | Document / workspace symbols |
| `<leader>ch` | Toggle inlay hints |
| `[d` / `]d`, `<leader>cd` | Prev / next diagnostic, show line diagnostics |
| `C-s` (insert) | Signature help |

**Completion (blink.cmp)**

| Key | Action |
| --- | --- |
| `C-Space` | Open menu |
| `C-n` / `C-p` | Next / previous item |
| `Enter` | Accept |
| `C-e` | Close menu |
| `Tab` / `S-Tab` | Next / previous snippet field |
| `C-b` / `C-f` | Scroll docs |

**Git (gitsigns)**

| Key | Action |
| --- | --- |
| `]h` / `[h` | Next / previous hunk |
| `<leader>gs` / `<leader>gr` | Stage / reset hunk |
| `<leader>gp` | Preview hunk |
| `<leader>gb` | Blame line |
| `<leader>gd` | Diff file |
