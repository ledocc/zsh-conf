(defun ledocc-make-sure-package-installed (package)

  ;(print "install %S" package)
  ; activate all the packages (in particular autoloads)
  (package-initialize)

  ; fetch the list of packages available
  (unless package-archive-contents
    (package-refresh-contents))

  ; install the missing packages
  (unless (package-installed-p package)
    (package-install package))
  )
