-- =============================================================================
-- KEYMAP CONFIGURATION
-- Combined from: ThePrimeagen, TJ DeVries, HenryMisc, and Community Best Practices
-- =============================================================================

-- Set Space as the leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Shorten function name for readability
local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- =============================================================================
-- 1. SYSTEM CLIPBOARD & REGISTERS
-- =============================================================================

-- THE MISSING PIECE: Copy to System Clipboard
-- By default, Vim copies to its own internal clipboard. These remaps allow you
-- to copy from Vim and paste into your browser/slack/discord.
-- "asbjornHaland" from Primeagen's config
keymap({"n", "v"}, "<leader>y", [["+y]], { desc = "Yank to system clipboard" })
keymap("n", "<leader>Y", [["+Y]], { desc = "Yank line to system clipboard" })

-- THE GREATEST REMAP EVER (ThePrimeagen)
-- Normally, if you highlight text and paste over it, the text you replaced 
-- overwrites your clipboard. This stops that behavior. 
-- It deletes the highlighted text into the 'void' register ("_d) before pasting.
keymap("x", "<leader>p", [["_dP]], { desc = "Paste without losing current clipboard" })

-- Delete to void register
-- Use this if you want to delete something without it overwriting your clipboard
-- keymap({"n", "v"}, "<leader>d", [["_d]], { desc = "Delete without yanking" })

-- =============================================================================
-- 2. NAVIGATION & SCROLLING (DX IMPROVEMENTS)
-- =============================================================================

-- CENTERING CURSOR (ThePrimeagen)
-- When you scroll down half a page (C-d) or up (C-u), your cursor stays in the
-- middle of the screen (zz). This reduces eye strain.
keymap("n", "<C-d>", "<C-d>zz", { desc = "Scroll down & center" })
keymap("n", "<C-u>", "<C-u>zz", { desc = "Scroll up & center" })

-- SEARCH CENTERING
-- When jumping to the next search result (n) or previous (N), open folds (zv) 
-- and center the cursor (zz).
keymap("n", "n", "nzzzv", { desc = "Next search match & center" })
keymap("n", "N", "Nzzzv", { desc = "Prev search match & center" })

-- BETTER WINDOW NAVIGATION (Your preference)
-- Instead of pressing Ctrl+w then h/j/k/l, just hold Ctrl and move.
keymap("n", "<C-h>", "<C-w>h", { desc = "Window Left" })
keymap("n", "<C-j>", "<C-w>j", { desc = "Window Down" })
keymap("n", "<C-k>", "<C-w>k", { desc = "Window Up" })
keymap("n", "<C-l>", "<C-w>l", { desc = "Window Right" })

-- FILE EXPLORER
keymap("n", "<leader>e", ":Explore<CR>", { desc = "Open file explorer (Netrw)" })

-- =============================================================================
-- 3. EDITING & TEXT MANIPULATION
-- =============================================================================

-- MOVE SELECTED LINES (ThePrimeagen / VS Code style)
-- Highlight text in visual mode and press J or K to move the whole block up or down.
-- It automatically handles indentation (=gv) for you.
keymap("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move block down" })
keymap("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move block up" })

-- STATIC CURSOR JOIN
-- Default J joins lines but moves the cursor to the end of the line. 
-- This keeps the cursor in place (mz...`z) while joining.
keymap("n", "J", "mzJ`z", { desc = "Join lines, keep cursor pos" })

-- BETTER INDENTING
-- In visual mode, pressing < or > normally exits visual mode. 
-- These maps keep you in visual mode so you can spam < < < to indent multiple times.
keymap("v", "<", "<gv", { desc = "Indent left & keep selection" })
keymap("v", ">", ">gv", { desc = "Indent right & keep selection" })

-- YANK BEHAVIOR FIX
-- Make Y behave like C or D (act from cursor to end of line). 
-- Default Vim Y yanks the whole line, which is inconsistent.
keymap("n", "Y", "y$", { desc = "Yank to end of line" })

-- =============================================================================
-- 4. UTILITIES  
-- =============================================================================

-- CLEAR SEARCH HIGHLIGHTS (Yours)
keymap("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })

-- FAST SAVE
keymap("n", "<C-s>", ":w<CR>", { desc = "Save file" })

-- SEARCH AND REPLACE WORD UNDER CURSOR (ThePrimeagen)
-- This is "hilarious" but useful. It automatically types out the regex to 
-- replace the word you are currently hovering over, globally in the file.
-- Uncomment to use:
-- keymap("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word under cursor" })

-- MAKE FILE EXECUTABLE
-- Quickly chmod +x the current file (good for shell scripts)
-- keymap("n", "<leader>x", "<cmd>!chmod +x %<CR>", { desc = "Make executable" })

-- LUA EXECUTION (TJ DeVries)
-- Highlight a line of Lua code and execute it. 
-- Useful if you are editing your own Nvim config and want to test a line instantly.
-- keymap("n", "<space><space>x", "<cmd>source %<CR>", { desc = "Source current file" })
-- keymap("n", "<space>x", ":.lua<CR>", { desc = "Execute current line" })
-- keymap("v", "<space>x", ":lua<CR>", { desc = "Execute selected lua" })

-- DISABLE ANNOYING THINGS
keymap("n", "Q", "<nop>", { desc = "Disable Ex Mode" })

-- Toggle statusline visibility
--keymap("n", "<leader>uz", function()
 --   if vim.opt.laststatus:get() == 0 then
   --     vim.opt.laststatus = 3
    --else
      --  vim.opt.laststatus = 0
    --end
--end, { desc = "Toggle Minimalist Zen Mode" })

--keymap("n","<leader>uz",{desc="Toggle Minimal Zen Mode"})
