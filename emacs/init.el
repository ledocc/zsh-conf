(load-file "~/.emacs.d/elisp/load-all.el")
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(inhibit-startup-screen t)
 '(package-selected-packages
   '(docker-compose-mode dockerfile-mode magit-gitflow magit yaml-mode solarized-theme)))
   '(editorconfig magit-gitflow magit yaml-mode solarized-theme)))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(dockerfile-image-name ((t (:inherit font-lock-type-face))))
 '(font-lock-keyword-face ((t (:foreground "blue"))))
 '(sh-heredoc ((t (:foreground "magenta" :weight bold))))
 '(help-key-binding ((t (:inherit fixed-pitch :foreground "green"))))
 '(smerge-markers ((t (:extend t :background "green")))))
 )

(setq load-path (cons (expand-file-name "~/.emacs.d/mode") load-path))
(require 'qmake-mode)

