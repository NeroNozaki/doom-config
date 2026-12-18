;;; misc.el -*- lexical-binding: t; -*-

(require 'use-package-ensure) ;; Load use-package-always-ensure
(setq use-package-always-ensure t) ;; Always ensures that a package is installed
(setq dired-kill-when-opening-new-dired-buffer nil)

(setq global-display-line-numbers-mode t)
(setq display-line-numbers-type 'relative)
(setq global-hl-line-mode nil)

(setq native-comp-async-report-warnings-errors 'silent)
;; Keep native compilation from saturating every core after a rebuild (a new
;; Emacs store path invalidates the whole .eln cache). Matches the job count
;; used by `emacs-eln-warm', so opening Emacs mid-warm-up can't stack to 6 jobs.
(setq native-comp-async-jobs-number 2)
(setq warning-minimum-level :error)

(setq scroll-conservatively 10) ;; Smooth scrolling
(setq scroll-margin 5)

(setq pixel-scroll-precision-mode t) ;; Precise pixel scrolling. i.e. smooth scrolling (GUI only)
(setq pixel-scroll-precision-use-momentum nil)

(setq indent-tabs-mode nil) ;; Only use spaces for indentation
(setq tab-width 4)
(setq sgml-basic-offset 4) ;; Set Html mode indentation to 4

(setq delete-by-moving-to-trash t)

(setq shell-file-name (executable-find "bash"))
(setq doom-font (font-spec :family "RecMonoCasual Nerd Font" :size 16))
(setq wdired-allow-to-change-permissions t)

(setq-default line-spacing 0.12)
(display-battery-mode +1)
(setq-default fill-column 130)

(add-hook 'org-mode-hook (lambda () (org-superstar-mode 1)))
(add-hook 'org-mode-hook #'auto-fill-mode)
(add-hook 'org-mode-hook #'visual-line-mode)

(setq +default-want-RET-continue-comments nil
      +evil-want-o/O-to-continue-comments nil)

(global-subword-mode 1)
(global-colorful-mode 1)
(context-menu-mode 1)

(provide 'misc)
