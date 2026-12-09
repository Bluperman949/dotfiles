let g:zig_fmt_autosave=0

set tabstop=2
set shiftwidth=2
set expandtab

set colorcolumn=80,120

ino <buffer> __ _<space>=<space>
ino <buffer> _+ =>
ino <buffer> [c []const<space>
ino <buffer> [s [:0]const<space>
ino <buffer> [v @Vector()<left>
ino <buffer> {{ .{}<left>
snor <buffer> { .{}<left>
ino <buffer> {S struct<space>{};<left><left>
