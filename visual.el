;;; visual.el -*- lexical-binding: t; -*-

(when (display-graphic-p)
  (set-frame-parameter nil 'alpha-background 80)
  (add-to-list 'default-frame-alist '(alpha-background . 80)))

;; (when (display-graphic-p)
;;   (set-frame-parameter nil 'alpha 80)
;;   (add-to-list 'default-frame-alist '(alpha . 80)))
