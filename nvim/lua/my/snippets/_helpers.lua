local M = {}

M.srcname = function (argnode, parent)
  return vim.fn.fnamemodify(parent.env.TM_FILENAME, ':r')
end

return M
