return {
	 
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- icons for files
    config = function()
        require("nvim-tree").setup({
            view = {
                width = 30,
                side = "left",
            },
            renderer = {
                highlight_git = true,
                highlight_opened_files = "name",
            },
            filters = {
                dotfiles = false, -- show dotfiles (set to true to hide)
            },
            git = {
                enable = true,
            },
        })

        -- keymap to toggle the tree
        vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { silent = true })
    end,


}
