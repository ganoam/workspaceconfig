-- re-read index state before acting: gitsigns' hunk caches update on
-- attach/save and its own stage calls, so changes (un)staged outside this
-- session are invisible until refresh() pulls git_obj + update
local function fresh(fn)
  return function() require('gitsigns').refresh(fn) end
end

-- whether an unstaged hunk overlaps [l1, l2]; get_hunks() reports unstaged
-- hunks only. gitsigns' stage_hunk() toggles (unstages when no unstaged hunk
-- overlaps the range), so the stage/unstage maps use this to stay directional
local function unstaged_hunk_at(l1, l2)
  for _, h in ipairs(require('gitsigns').get_hunks() or {}) do
    local vend = math.max(h.added.start + h.added.count - 1, h.added.start)
    if l1 <= vend and l2 >= h.added.start then
      return true
    end
  end
  return false
end

-- git hunk engine: signs, staging, hunk maps (replaces vim-gitgutter)
return {
  'lewis6991/gitsigns.nvim',
  event = 'BufReadPre',
  opts = { signcolumn = true },
  keys = {
    { '<leader>hl',
      fresh(function()
        local l1, l2 = vim.fn.line('.'), vim.fn.line('v')
        local lo, hi = math.min(l1, l2), math.max(l1, l2)
        if unstaged_hunk_at(lo, hi) then
          require('gitsigns').stage_hunk({ lo, hi })
        end
      end),
      mode = 'x',
      desc = "Stage selected lines" },
    { '<leader>hp', function() require('gitsigns').preview_hunk() end, desc = "Preview hunk" },
    { '<leader>hs',
      fresh(function()
        local l = vim.fn.line('.')
        if unstaged_hunk_at(l, l) then require('gitsigns').stage_hunk() end
      end),
      desc = "Stage hunk" },
    { '<leader>hu',
      fresh(function()
        local l = vim.fn.line('.')
        if not unstaged_hunk_at(l, l) then require('gitsigns').stage_hunk({ l, l }) end
      end),
      desc = "Unstage hunk" },
    { '<leader>hu',
      fresh(function()
        local l1, l2 = vim.fn.line('.'), vim.fn.line('v')
        local lo, hi = math.min(l1, l2), math.max(l1, l2)
        if not unstaged_hunk_at(lo, hi) then
          require('gitsigns').stage_hunk({ lo, hi })
        end
      end),
      mode = 'x',
      desc = "Unstage selected lines" },
    { '<leader>hr', fresh(function() require('gitsigns').reset_hunk() end), desc = "Reset hunk" },
    { '<leader>hr',
      fresh(function()
        local l1, l2 = vim.fn.line('.'), vim.fn.line('v')
        require('gitsigns').reset_hunk({ math.min(l1, l2), math.max(l1, l2) })
      end),
      mode = 'x',
      desc = "Reset selected lines" },
    { ']c', function() require('gitsigns').nav_hunk('next') end, desc = "Next hunk" },
    { '[c', function() require('gitsigns').nav_hunk('prev') end, desc = "Previous hunk" },
    { 'ic', function() require('gitsigns').select_hunk() end, mode = { 'o', 'x' }, desc = "Inner hunk" },
    { 'ac', function() require('gitsigns').select_hunk() end, mode = { 'o', 'x' }, desc = "A hunk" },
  },
}
