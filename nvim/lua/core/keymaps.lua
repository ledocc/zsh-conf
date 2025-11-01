-- On définit notre touche leader sur espace
vim.g.mapleader = " "

local keymap = vim.keymap.set
-- Raccourci pour la fonction set

-- on utilise ;; pour sortir du monde insertion
-- keymap("i", ";;", "<ESC>", { desc = "Sortir du mode insertion avec ;;" })

-- on efface le surlignage de la recherche
keymap("n", "<leader>nh", ":nohl<CR>", { desc = "Effacer le surlignage de la recherche" })

-- déplace le texte sélectionné vers le haut en mode normal
keymap("n", "<S-Up>", ":m -2<CR>==", { desc = "Déplace le texte sélectionné vers le haut" })
-- déplace le texte sélectionné vers le bas en mode normal
keymap("n", "<S-Down>", ":m +1<CR>==", { desc = "Déplace le texte sélectionné vers le bas" })

-- I déplace le texte sélectionné vers le haut en mode visuel
keymap("v", "<S-Up>", ":m .-2<CR>gv=gv", { desc = "Déplace le texte sélectionné vers le haut en mode visuel" })
-- K déplace le texte sélectionné vers le bas en mode visuel
keymap("v", "<S-Down>", ":m .+1<CR>gv=gv", { desc = "Déplace le texte sélectionné vers le bas en mode visuel" })

-- déplace le texte sélectionné vers le haut en mode insert
keymap("i", "<S-Up>", "<Esc>:m -2<CR>==gi", { desc = "Déplace le texte sélectionné vers le haut" })
-- déplace le texte sélectionné vers le bas en mode insert
keymap("i", "<S-Down>", "<Esc>:m +1<CR>==gi", { desc = "Déplace le texte sélectionné vers le bas" })

-- I déplace le texte sélectionné vers le haut en mode visuel bloc (activé avec V)
-- keymap(
-- 	"x",
-- 	"<S-i>",
-- 	":move '<-2<CR>gv-gv",
-- 	{ desc = "Déplace le texte sélectionné vers le haut en mode visuel bloc" }
-- )
-- K déplace le texte sélectionné vers le bas en mode visuel (activé avec V)
-- keymap(
-- 	"x",
-- 	"<S-k>",
-- 	":move '>+1<CR>gv-gv",
-- 	{ desc = "Déplace le texte sélectionné vers le bas en mode visuel bloc" }
-- )

-- Changement de fenêtre avec Ctrl + déplacement uniquement au lieu de Ctrl-w + déplacement
keymap("n", "<C-Left>", "<C-w>h", { desc = "Déplace le curseur dans la fenêtre de gauche" })
keymap("n", "<C-j>", "<C-w>j", { desc = "Déplace le curseur dans la fenêtre du bas" })
keymap("n", "<C-k>", "<C-w>k", { desc = "Déplace le curseur dans la fenêtre du haut" })
keymap("n", "<C-Right>", "<C-w>l", { desc = "Déplace le curseur dans la fenêtre droite" })

-- Navigation entre les buffers
keymap("n", "<S-Right>", ":bnext<CR>", { desc = "Move to next buffer" })
keymap("n", "<S-Left>", ":bprevious<CR>", { desc = "Move to previous buffer" })
