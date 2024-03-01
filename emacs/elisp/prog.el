
(ledocc-make-sure-package-installed  'ws-butler)
(require 'ws-butler)
(add-hook 'prog-mode-hook #'ws-butler-mode)

(use-package editorconfig
  :ensure t
  :config
  (editorconfig-mode 1))
