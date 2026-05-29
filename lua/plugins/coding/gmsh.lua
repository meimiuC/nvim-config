return {
	"vim-scripts/gmsh.vim",

	init = function()
		vim.filetype.add({
			extension = {
				geo = "gmsh",
			},
		})
	end,

	ft = "gmsh",
}
