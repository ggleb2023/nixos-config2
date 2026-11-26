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
