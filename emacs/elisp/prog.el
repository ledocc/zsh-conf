
(ledocc-make-sure-package-installed  'ws-butler)
(require 'ws-butler)
(add-hook 'prog-mode-hook #'ws-butler-mode)
