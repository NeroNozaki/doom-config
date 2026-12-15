;;; modes.el -*- lexical-binding: t; -*-

;; Doom's :lang lua module also associates .luau with lua-mode, and
;; `add-to-list' will not move an existing entry to the front. Rebuild the
;; association explicitly so .luau buffers always get luau-mode.
(use-package! luau-mode
  :defer t)

(setq auto-mode-alist
      (cons '("\\.luau\\'" . luau-mode)
            (seq-remove (lambda (entry)
                          (equal (car-safe entry) "\\.luau\\'"))
                        auto-mode-alist)))

(provide 'modes)
