;;; init.el -*- lexical-binding: t; -*-

(doom! :completion
       (company +childframe)
       vertico
       
       :ui
       (smooth-scroll +interpolate)
       doom
       (modeline +light)
       nav-flash
       ophints
       (popup +defaults)
       window-select

       :editor
       word-wrap

       :emacs
       undo

       :term
       eshell
       vterm

       :os
       (tty +osc)

       :lang
       emacs-lisp
       (common-lisp +tree-sitter)
       (rust +lsp +tree-sitter)
       (nix +lsp +tree-sitter)
       (cc +lsp +tree-sitter)
       (javascript +lsp +tree-sitter)
       (web +lsp +tree-sitter)
       
       :tools
       (lsp +eglot)
       tree-sitter
              
       :config
       (default +bindings +smartparens))
