;;;-*- lexical-binding: t; -*-

;;(when (require 'yotsuba-theme nil t)
;;  (load-theme 'yotsuba t))

(setq doom-theme 'tomorrow-4chan-night)

(setq display-time-default-load-average nil)
(setq display-time-format "%H:%M")
(display-time-mode 1)

(setq org-clock-sound t)
(setq org-agenda-files '("~/org/"))

(setq inhibit-startup-screen-mode t)
(setq inhibit-startup-screen t)

(modify-frame-parameters nil '((undecorated . t)))
(when (fboundp 'menu-bar-mode)   (menu-bar-mode -1))
(when (fboundp 'tool-bar-mode)   (tool-bar-mode -1))
(when (fboundp 'scroll-bar-mode) (scroll-bar-mode -1))

(global-set-key
 (kbd "<f5>")
 (lambda ()
   (interactive)
   (load (expand-file-name "config-local.el" doom-local-dir))))

;;font
(setq doom-font
      (font-spec :family "Iosevka Nerd Font Mono"
                 :size 22
                 :weight 'medium))

(setq doom-variable-pitch-font
      (font-spec :family "Iosevka Nerd Font Propo" :size 22))

(setq doom-big-font
      (font-spec :family "Iosevka Nerd Font Mono" :size 24))

(setq nerd-icons-font-family "Iosevka Nerd Font Mono")

(global-display-line-numbers-mode t)
(column-number-mode t)
(setq-default indent-tabs-mode nil)

(setq select-enable-clipboard t)

(when (executable-find "wl-copy")
  (setq interprogram-cut-function
        (lambda (text)
          (let ((process-connection-type nil))
            (call-process "wl-copy" nil nil nil text))))
  (setq interprogram-paste-function
        (lambda ()
          (shell-command-to-string "wl-paste -n"))))

(when (and (not (executable-find "wl-copy")) (executable-find "xclip"))
  (setq interprogram-cut-function
        (lambda (text)
          (let ((process-connection-type nil))
            (call-process "xclip" nil nil nil "-selection" "clipboard" text))))
  (setq interprogram-paste-function
        (lambda ()          (shell-command-to-string "xclip -o -selection clipboard"))))

(defun org-display-inline-images-fun ()
  (interactive)
  (org-display-inline-images t t))
(global-set-key (kbd "C-c C-x C v")
                'do-org-show-all-inline-images)
