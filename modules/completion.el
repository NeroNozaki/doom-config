;;; completion.el -*- lexical-binding: t; -*-
;;; Commentary:
;;
;; Corfu/cape completion, mirroring the blink.cmp setup in
;; ~/.dotfiles/config/nvim/lua/plugins/completion.lua:
;;
;;   sources       = lsp + path + snippets  -> eglot + cape-file + yasnippet-capf
;;   snippets      = LuaSnip               -> yasnippet
;;   fuzzy         = lua                   -> orderless (:completion corfu +orderless)
;;   documentation = auto_show false       -> corfu-popupinfo, shown on <C-space>
;;   signature     = enabled               -> eldoc (eglot)
;;   keymap        = default preset        -> remapped in `corfu-map'
;;
;; blink's `default' preset is:
;;   <C-y>      accept
;;   <C-n>/<C-p> or <down>/<up>  select next/previous
;;   <C-space>  show menu, then toggle documentation
;;   <C-e>      hide menu
;;   <C-k>      toggle signature help
;;   <Tab>/<RET>/<BS> keep their normal insert-mode actions
;;
;;; Code:

;;
;;; Sources

;; blink's `path' source. Doom already adds `cape-file' to prog-mode; expose it
;; in the other editing modes too. `add-hook' dedupes, so this is harmless where
;; Doom has already registered it.
(defun +completion-add-cape-file-h ()
  "Offer blink's `path' completion source in the current buffer."
  (add-hook 'completion-at-point-functions #'cape-file -10 t))

(dolist (hook '(prog-mode-hook text-mode-hook conf-mode-hook))
  (add-hook hook #'+completion-add-cape-file-h))

;; blink's `snippets' source. Doom wires `yasnippet-capf' up for us when the
;; :editor snippets module is enabled; look candidates up by their key, like
;; blink/LuaSnip triggers.
(after! yasnippet-capf
  (setq yasnippet-capf-lookup-by 'key))

;; blink's `lsp' source is provided by `eglot-completion-at-point'. Doom makes
;; it non-exclusive (completion/corfu), so it merges with the path and snippet
;; sources above instead of replacing them.

;;
;;; Matching

;; blink's fuzzy matcher is case-insensitive. Orderless defaults to smart case
;; (uppercase input makes matching case-sensitive), so disable that and let
;; `completion-ignore-case' decide instead.
(after! orderless
  (setq orderless-smart-case nil))

(setq completion-ignore-case t)

;;
;;; Documentation and signature help

(after! corfu-popupinfo
  ;; blink: completion.documentation.auto_show = false with
  ;; auto_show_delay_ms = 500. Don't pop documentation on selection; open it
  ;; with <C-space>, then keep it updated after half a second.
  (setq corfu-popupinfo-delay '(nil . 0.5)))

(defun +completion/toggle-documentation ()
  "Toggle candidate documentation, like blink.cmp's <C-space>."
  (interactive)
  (require 'corfu-popupinfo)
  (corfu-popupinfo-documentation))

(defun +completion/toggle-signature-help ()
  "Toggle Eldoc's documentation buffer, which holds signature help.

Mirrors blink.cmp's `toggle_signature' action (<C-k>)."
  (interactive)
  (let ((buf (and (bound-and-true-p eldoc--doc-buffer)
                  (buffer-live-p eldoc--doc-buffer)
                  eldoc--doc-buffer)))
    (if-let ((win (and buf (get-buffer-window buf t))))
        (ignore-errors (delete-window win))
      (condition-case nil
          (eldoc-doc-buffer t)
        (user-error (message "No signature help available"))))))

;;
;;; Keybindings (blink.cmp `default' preset)

(after! corfu
  ;; blink preselects the first candidate, so <C-y> can accept it right away.
  (setq corfu-preselect 'first)

  ;; Evil's insert-state bindings outrank plain keys placed in `corfu-map'.
  ;; `:gi' makes `map!' also create Evil's auxiliary insert keymap for
  ;; `corfu-map', which does take precedence while the popup is open.
  (map! :map corfu-map
        :gi "C-y" #'corfu-insert            ; accept (insert into buffer)
        :gi "C-n" #'corfu-next              ; select next
        :gi "C-p" #'corfu-previous          ; select previous
        :gi "<down>" #'corfu-next
        :gi "<up>" #'corfu-previous
        :gi "C-e" #'corfu-quit              ; hide menu
        :gi "C-k" #'+completion/toggle-signature-help
        ;; <C-space> again shows/hides documentation (blink's
        ;; show_documentation/hide_documentation).
        :gi "C-SPC" #'+completion/toggle-documentation
        :gi "C-@" #'+completion/toggle-documentation)

  (map! :map corfu-mode-map
        ;; <C-space> opens the completion menu (blink's `show').
        :gi "C-SPC" #'corfu-complete
        :gi "C-@" #'corfu-complete)

  ;; blink's default preset leaves <RET>/<TAB>/<BS> alone. Remove Corfu's and
  ;; Doom's bindings -- both the plain and the Evil auxiliary ones -- so these
  ;; keys fall through to their regular insert-state actions instead of
  ;; accepting the candidate, moving through the list, or resetting completion
  ;; (Doom makes <BS> call `corfu-reset' when a candidate is selected).
  (dolist (key (list (kbd "RET") [return]
                     (kbd "TAB") [tab]
                     (kbd "S-TAB") [backtab]
                     [backspace] (kbd "DEL")))
    (define-key corfu-map key nil)
    (when (fboundp 'evil-define-key*)
      (evil-define-key* 'insert corfu-map key nil))))

(provide 'my-completion)
;;; completion.el ends here
