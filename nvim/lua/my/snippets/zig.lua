local ls = require'my.snippets._defs'
local s, i, t, rep = ls.s, ls.i, ls.t, ls.rep

return {
  s('this', { t('@This()') }),
  s('self', { t('self: *@This()') }),
  s('whii', {
    t('while ('),
    i(1, 'i'),
    t(' < '),
    i(2, 'len'),
    t(') : ('),
    rep(1),
    t(' += 1) {'),
    i(0),
    t('}')
  }),
  s('fns', {
    t('fn '),
    i(1, 'name'),
    t('(self: *@This()'),
    i(2),
    t(') '),
    i(3, '!void'),
    t(' {'),
    i(0),
    t('}'),
  }),
  s('importzig', {
    t('const '),
    i(1),
    t(' = @import("'),
    rep(1),
    t('.zig");'),
  }),
}
