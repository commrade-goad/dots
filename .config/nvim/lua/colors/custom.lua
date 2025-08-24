local custom_color = {
    base00 = "#171A17",
    base01 = "#171A17",
    base02 = "#2E332E",
    base03 = "#454D45",

    base04 = "#8E9E8F",
    base05 = "#BCD1BD",
    base06 = "#D7D880",
    base07 = "#92BC94",

    base08 = "#C1374E",
    base09 = "#D7D880",
    base0A = "#8EA2D5",
    base0B = "#89C995",

    base0C = "#89C995",
    base0D = "#AD82BE",
    base0E = "#8EA2D5",
    base0F = "#82BEBE"
}

vim.api.nvim_set_hl(0, "TrailingWhitespace", { bg = "#C1374E" })

return custom_color
