return {
  -- For <leader>t; loaded the first time one of its schemes is used. Pinned
  -- because it has file names differing only in case, which look like local
  -- changes on macOS and make updates fail.
  { "flazz/vim-colorschemes", lazy = true, pin = true },
}
