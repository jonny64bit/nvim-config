local M = {}

--- Expand a GitHub "owner/repo" short name to a full URL.
---@param repo string
---@return string
function M.gh(repo)
    return "https://github.com/" .. repo
end

--- vim.pack.add without the install confirmation prompt.
---@param specs (string|vim.pack.Spec)[]
function M.add(specs)
    vim.pack.add(specs, { confirm = false })
end

return M
