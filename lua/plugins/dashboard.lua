-- Dashboard header override: custom greeting instead of the default LazyVim logo.
--
-- Generated with: figlet -f univers "Hola Will!"
-- Other big fonts worth trying: colossal, doh, doom, big, univers
-- Galleries: http://www.figlet.org/examples.html
return {
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          header = [[

88        88             88               I8,        8        ,8I 88 88 88 88
88        88             88               `8b       d8b       d8' "" 88 88 88
88        88             88                "8,     ,8"8,     ,8"     88 88 88
88aaaaaaaa88  ,adPPYba,  88 ,adPPYYba,      Y8     8P Y8     8P   88 88 88 88
88""""""""88 a8"     "8a 88 ""     `Y8      `8b   d8' `8b   d8'   88 88 88 88
88        88 8b       d8 88 ,adPPPPP88       `8a a8'   `8a a8'    88 88 88 ""
88        88 "8a,   ,a8" 88 88,    ,88        `8a8'     `8a8'     88 88 88 aa
88        88  `"YbbdP"'  88 `"8bbdP"Y8         `8'       `8'      88 88 88 88

          ]],
        },
      },
    },
  },
}
