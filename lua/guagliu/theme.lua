local M = {}

M.colors = {
  name = "guagliu",
  author = "Dario, btw",
  fg = "#efefed",
  bg = "#0d0d0d",
  -- raw palette as provided in guagliu.txt (16 colors)
  color = {
    "#232325",
    "#b03b3b",
    "#7c9e42",
    "#de935f",
    "#4575a8",
    "#8d3ea7",
    "#38b4b2",
    "#a6aaaf",
    "#424245",
    "#c85555",
    "#99ba60",
    "#f0c674",
    "#6d90bd",
    "#a25eb8",
    "#75c9c8",
    "#bbbec2",
  },
  -- extra palette entries used as accents
  accent = { "#f0c674", "#de935f" },
  -- ANSI palette (indices 0-15)
  ansi = {
    "#232325",
    "#b03b3b",
    "#7c9e42",
    "#de935f",
    "#4575a8",
    "#8d3ea7",
    "#38b4b2",
    "#a6aaaf",
    "#424245",
    "#c85555",
    "#99ba60",
    "#f0c674",
    "#6d90bd",
    "#a25eb8",
    "#75c9c8",
    "#bbbec2",
  },
}

M.terminal = {
  [0]  = "#232325",
  [1]  = "#b03b3b",
  [2]  = "#7c9e42",
  [3]  = "#de935f",
  [4]  = "#4575a8",
  [5]  = "#8d3ea7",
  [6]  = "#38b4b2",
  [7]  = "#a6aaaf",
  [8]  = "#424245",
  [9]  = "#c85555",
  [10] = "#99ba60",
  [11] = "#f0c674",
  [12] = "#6d90bd",
  [13] = "#a25eb8",
  [14] = "#75c9c8",
  [15] = "#bbbec2",
}

return M
