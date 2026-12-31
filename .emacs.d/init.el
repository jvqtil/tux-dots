;; -*- lexical-binding: t; -*-
(package-initialize)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/") t)

(blink-cursor-mode 0)
(global-display-line-numbers-mode 1)
(set-face-attribute 'default nil :family "JetBrains Mono" :height 120)
(setq backup-directory-alist `(("." . "~/.emacs.d/backups/")))
(setq auto-save-file-name-transforms
      `((".*" "~/.emacs.d/auto-save-list/" t)))
(setq vc-follow-symlinks t)

(setq custom-file "~/.emacs.d/custom.el")
(load-file custom-file)

(load-file "~/.emacs.d/gd-mangowm-theme.el")
(enable-theme 'gruber-darker)

(use-package company
  :ensure t
  :init (global-company-mode))
(ido-mode 1)
(ido-everywhere 1)
(use-package smex
  :ensure t
  :init (global-set-key (kbd "M-x") 'smex))
(use-package ido-completing-read+
  :ensure t
  :init (ido-ubiquitous-mode 1))

(use-package multiple-cursors
  :ensure t
  :config
  (global-set-key (kbd "C->") 'mc/mark-next-like-this)
  (global-set-key (kbd "C-<") 'mc/mark-previous-like-this))
(global-set-key (kbd "M-w") 'u/copy)
(global-set-key (kbd "C-<return>") 'u/newline-below)
(global-set-key (kbd "C-,") 'u/duplicate-line)
(use-package move-text
  :ensure t
  :config
  (global-set-key (kbd "M-p") 'move-text-up)
  (global-set-key (kbd "M-n") 'move-text-down))

(use-package magit
  :ensure t)

(use-package markdown-mode
  :ensure t)

(defun u/newline-below ()
  (interactive)
  (end-of-line)
  (newline-and-indent))

(defun u/duplicate-line ()
  (interactive)
  (let ((column (- (point) (point-at-bol)))
        (line (let ((s (thing-at-point 'line t)))
                (if s (string-remove-suffix "\n" s) ""))))
    (move-end-of-line 1)
    (newline)
    (insert line)
    (move-beginning-of-line 1)
    (forward-char column)))

(defun u/copy ()
  (interactive)
  (if (use-region-p)
      (kill-ring-save (region-beginning) (region-end))
    (kill-ring-save (line-beginning-position)
                    (line-beginning-position 2))))

(defun u/config ()
  "Opens config file"
  (interactive)
  (find-file user-init-file))
