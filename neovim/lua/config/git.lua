local M = {}

-- resolve the upstream base ref (e.g. "newscred/master").
-- remote priority newscred > upstream > origin matches the CMP workflow
-- (org remote is "newscred", not origin); branch falls back master -> main.
function M.base_ref()
  local remotes = vim.fn.systemlist({ "git", "remote" })
  local remote = vim.tbl_contains(remotes, "newscred") and "newscred"
    or vim.tbl_contains(remotes, "upstream") and "upstream"
    or "origin"

  local head = vim.fn.systemlist({ "git", "symbolic-ref", "--short", "refs/remotes/" .. remote .. "/HEAD" })[1]
  if vim.v.shell_error == 0 and head and head ~= "" then
    return head
  end
  for _, b in ipairs({ "master", "main" }) do
    vim.fn.system({ "git", "rev-parse", "--verify", remote .. "/" .. b })
    if vim.v.shell_error == 0 then
      return remote .. "/" .. b
    end
  end
  return remote .. "/master"
end

function M.default_branch()
  return (M.base_ref():gsub("^[^/]+/", ""))
end

return M
