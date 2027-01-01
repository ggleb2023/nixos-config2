;;;-*- lexical-binding: t; -*-
;; init.el

(let ((local-config
       (expand-file-name "config-local.el" doom-local-dir)))
  (when (file-exists-p local-config)
    (load local-config nil t)))

(use-package! direnv
  :when (executable-find "direnv")
  :config
  (setq direnv-always-show-summary nil)
  (direnv-mode 1)
  (add-hook 'rust-mode-hook #'direnv-update-environment))

(use-package! reverse-im
  :demand t
  :config
  (reverse-im-mode t)
  :custom
  (reverse-im-input-methods '("russian-computer")))

(after! sly
  (setq inferior-lisp-program (or (executable-find "sbcl") "sbcl")
        sly-default-lisp 'sbcl))

(use-package! paredit
  :hook ((lisp-mode . paredit-mode)
         (inferior-lisp-mode . paredit-mode)
         (sly-mrepl-mode . paredit-mode)))

(use-package! aggressive-indent
  :hook ((emacs-lisp-mode . aggressive-indent-mode)
         (lisp-mode       . aggressive-indent-mode)
         (sly-mrepl-mode  . aggressive-indent-mode)))

(use-package! auto-dark
  :init
  (setq auto-dark-themes
        '((modus-vivendi-tinted)
          (modus-operandi)))
  :config
  (auto-dark-mode 1))
