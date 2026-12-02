;;; .emacs --- Emacs configuration -*- lexical-binding: t; -*-

;; Appearance
(setq inhibit-startup-screen t)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(menu-bar-mode -1)
(add-to-list 'default-frame-alist
             '(font . "FantasqueSansM Nerd Font Mono-13"))

;; Comfortable editing
(cua-mode 1)
(setq-default indent-tabs-mode nil)
(setq ring-bell-function 'ignore)
(electric-pair-mode 1)
(global-auto-revert-mode 1)
(save-place-mode 1)
(savehist-mode 1)

;; Built-in completion and key discovery
(fido-vertical-mode 1)
(keymap-set icomplete-fido-mode-map
            "TAB" #'icomplete-fido-ret)
(which-key-mode 1)

(keymap-global-unset "C-d")

;; Show matching parentheses
(show-paren-mode 1)

;; Line and column in the mode line
(column-number-mode 1)

(require 'package)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/"))
(use-package doom-themes
  :ensure t)

;; Match the native COSMIC dark palette while keeping Doom's syntax faces.
(defun my/cosmic-dark-theme-faces (theme &optional _no-confirm no-enable)
  "Apply COSMIC's dark colors after loading and enabling THEME."
  (when (and (eq theme 'doom-sourcerer) (not no-enable))
    (let ((faces
           '((default ((t (:background "#1b1b1b" :foreground "#e7e7e7"))))
             (fringe ((t (:background "#1b1b1b"))))
             (line-number ((t (:background "#1b1b1b" :foreground "#969696"))))
             (line-number-current-line
              ((t (:background "#2a2a2a" :foreground "#e7e7e7" :weight bold))))
             (hl-line ((t (:background "#2a2a2a"))))
             (mode-line
              ((t (:background "#232323" :foreground "#bcbcbc" :box nil))))
             (mode-line-buffer-id
              ((t (:foreground "#dadada" :weight semibold))))
             (mode-line-inactive
              ((t (:background "#1b1b1b" :foreground "#969696" :box nil))))
             (vertical-border ((t (:foreground "#404040")))))))
      (apply #'custom-theme-set-faces theme faces)
      (dolist (face faces)
        (custom-theme-recalc-face (car face))))))

(advice-add 'load-theme :after #'my/cosmic-dark-theme-faces)

(use-package gnome-dark-style
  :ensure t
  :custom
  (gnome-light-theme 'modus-operandi)
  (gnome-dark-theme 'doom-sourcerer)
  :config
  (setopt gnome-dark-style-sync t))

;; (use-package envrc
;;   :ensure t
;;   :hook (after-init . envrc-global-mode))

;; (defun my/nix-compile-command ()
;;   (setq-local compile-command
;;               "sudo nixos-rebuild switch --flake /home/haaksk/nixos#nixos"))

;; (use-package nix-mode
;;   :ensure t
;;   :pin melpa
;;   :custom (nix-nixfmt-args '("-"))
;;   :mode "\\.nix\\'"
;;   :hook ((nix-mode . eglot-ensure)
;;          (nix-mode . my/nix-compile-command)))

(add-hook 'python-mode-hook #'eglot-ensure)
(add-hook 'c-mode-hook #'eglot-ensure)

(use-package yaml-mode
  :ensure t
  :mode "\\.ya?ml\\'"
  :custom (yaml-indent-offset 2))

(use-package jinja2-mode
  :ensure t
  :mode "\\.j2\\'")

(setq eldoc-echo-area-use-multiline-p nil)

(add-hook 'prog-mode-hook #'completion-preview-mode)
(global-set-key (kbd "C-<tab>") #'completion-at-point)

(keymap-global-set "<f5>" #'compile)

;;; init.el ends here
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
