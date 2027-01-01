;; -*- no-byte-compile: t; -*-
;;; $DOOMDIR/packages.el

(package! evil-escape :disable t)
(package! dotenv-mode)
(package! direnv)
(package! yotsuba-theme
  :pin "43edc17ad4c8a6deea9ff3fc8bc676ae9a574f38"
  :recipe (:host github
           :repo "Senka07/4chan-emacs-themes"))
(package! reverse-im)
(package! paredit)
(package! cl-lib)
(package! aggressive-indent)
(package! telega)
(package! auto-dark)
