;;; Shion-Valorheart-theme.el --- theme based around Shion's color palette  -*- lexical-binding: t; -*-

(require 'autothemer)

(autothemer-deftheme
 Shion-Valorheart
 "A dark theme based on Shion's palette: dominant red, red/white/black outfits, sparse gold for metal, very rare cyan for gems/eyes."

 ((((class color) (min-colors 256)))

  ;; Palette — adjusted priorities
  (black             "#000000")
  (black-alt         "#0A0A0A")
  (white             "#D0D0D0")
  (white-bright      "#E8E8E8")
  (white-dim         "#C0C0C0")
  (red               "#D32F2F")
  (red-dim           "#B71C1C")
  (orange            "#e84302")
  (purple            "#883cf2")
  (pink              "#f973f0")
  (gold              "#E6B800")
  (yellow            "#ffd700")
  (green             "#16d102")
  (light-green       "#59fc1e")
  (lime              "#7efc2f")
  (turquoise         "#4fd6be")
  (blue              "#128aed")
  (baby-blue         "#82aaff")
  (blue-gem          "#00E5FF")
  (bright-blue       "#6cfcfc")
  (dark-gray         "#424242")
  (bright-gray       "#757575")
  (gray              "#757575")
  (highlight         "#2A2A2A")

  )

 ;; Face mappings — red dominant, blue/gold minimal
 ((default                    (:background black :foreground white))
  (cursor                     (:background gold))
  (region                     (:background highlight :foreground white :extend t))
  (highlight                  (:background highlight))
  (shadow                     (:foreground gray))
  (fringe                     (:background black))
  (line-number                (:foreground gray :background black))
  (line-number-current-line   (:foreground gold :background black-alt :weight 'bold))
  (mode-line                  (:background dark-gray :foreground white :box '(:line-width 1)))
  (mode-line-highlight        (:background gold))
  (mode-line-inactive         (:background black-alt :foreground white-dim :box '(:line-width 1)))
  (minibuffer-prompt          (:foreground red :weight 'bold))
  (math-number-face           (:foreground pink))
  (math-operator-face         (:foreground white))
  (error                      (:foreground red :weight 'bold :underline t))
  (success                    (:foreground blue-gem :weight 'bold))
  (warning                    (:foreground gold :weight 'bold))
  (isearch                    (:background gold :foreground black :weight 'bold))
  (lazy-highlight             (:background highlight))
  (link                       (:foreground blue-gem :underline t))
  (yas-field-highlight-face   (:background highlight :foreground red))

  ;; Doom stuff?
  (doom-modeline-battery-charging (:foreground gold :weight 'bold))
  (doom-modeline-battery-full (:foreground light-green :weight 'bold))
  (evil-goggles-default-face  (:background gold))

  ;; Vertico / Marginalia / Completion
  (vertico-current            (:background highlight :foreground white-bright :weight 'bold))
  (vertico-match              (:foreground red))

  (completions-common-part    (:foreground red))

  (marginalia-documentation   (:foreground gray))
  ;; (marginalia-file-priv-exec  (:foreground blue-gem))
  ;; (marginalia-function        (:foreground baby-blue))

  (completions-annotations    (:foreground gray))

  ;; JS2-mode extras
  (js2-function-param         (:foreground white-dim))
  (js2-external-variable      (:foreground gold))  ; Gold for globals/vars sometimes

  ;; Org-mode faces
  (org-level-2                (:foreground pink))
  (org-level-4                (:foreground orange))

  ;; font-lock-faces
  (font-lock-keyword-face       (:foreground red :weight 'bold))
  (font-lock-builtin-face       (:foreground red))
  (font-lock-function-name-face (:foreground baby-blue))
  (font-lock-function-call-face (:foreground baby-blue :inherit font-lock-function-name-face))
  (font-lock-variable-name-face (:foreground baby-blue :inherit nil))
  (font-lock-string-face        (:foreground green :slant 'italic))
  (font-lock-comment-face       (:foreground gray :slant 'italic))
  (font-lock-constant-face      (:foreground gold))
  (font-lock-type-face          (:foreground gold))
  (font-lock-number-face        (:foreground pink))

  ;; tree-sitter highlight faces
  (semantic-attribute-face            (:foreground baby-blue))
  (semantic-method-face               (:foreground orange :weight 'bold))
  (semantic-function-face             (:foreground baby-blue))
  (semantic-function-declaration-face (:inherit 'semantic-function-face :weight 'bold))
  (semantic-default-library           (:foreground blue))

  ;; eglot faces
  (eglot-semantic-declaration (:foreground 'unspecified :weight 'bold))
  (eglot-semantic-static      (:foreground baby-blue))
  (eglot-semantic-number      (:foreground pink))
  (eglot-semantic-operator    (:foreground white))
  (eglot-semantic-enum        (:foreground purple))
  (eglot-semantic-enumMember  (:foreground baby-blue))
  (eglot-semantic-struct      (:foreground light-green))
  (eglot-semantic-method      (:foreground orange :weight 'bold))
  (eglot-semantic-property    (:foreground bright-blue))
  (eglot-semantic-modifier    (:foreground 'unspecified))

  (eglot-semantic-defaultLibrary (:foreground blue))
  (eglot-highlight-symbol-face   (:foreground white-dim))

  ;; dired/terminal faces
  (dired-symlink              (:foreground turquoise))
  (dired-directory            (:inherit font-lock-function-name-face :foreground baby-blue))
  
  )


 ;; No post-load code needed for now
 )

;; Background transparency

(when (display-graphic-p)
  (set-frame-parameter nil 'alpha-background 80)
  (add-to-list 'default-frame-alist '(alpha-background . 80)))

(provide-theme 'Shion-Valorheart)
