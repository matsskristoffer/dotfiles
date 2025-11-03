return {
    "folke/trouble.nvim",
    opts = {},
    cmd = "Trouble",
    keys = {
        {
            "<leader>tt",
            function ()
                require("trouble").toggle("diagnostics")
            end
        },
        {
            "<leader>[t",
            function ()
                require("trouble").next({ jump = true })
            end
        },
        {
            "<leader>]t",
            function ()
                require("trouble").prev({ jump = true })
            end
        }
    }
}
