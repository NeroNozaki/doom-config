;;; eglot.el -*- lexical-binding: t; -*-

(setq eglot-ignored-server-capabilities '(:documentHighlightProvider))

;; luau-mode ships its own luau-lsp integration (luau-lsp.el). It builds the
;; eglot server command from these settings, so no separate eglot-luau glue is
;; needed. Noctalia is a plain Luau host, not Roblox: use the standard platform
;; and skip the Roblox-only network/FFlag machinery.
(after! luau-lsp
  (setq luau-lsp-backend 'eglot
        luau-lsp-platform 'standard
        luau-lsp-enable-fflag-sync nil
        luau-lsp-sourcemap-autogenerate nil
        luau-lsp-use-pinned-types nil)

  ;; Noctalia publishes its API as noctalia.d.luau. When a Luau buffer lives in
  ;; a project that has one, pass it to luau-lsp as a definition file so
  ;; `noctalia.*', `barWidget.*', etc. resolve. This hook must run before
  ;; `luau--configure-mode' (depth 0), which starts the language server.
  (defun +luau-add-noctalia-definitions-h ()
    "Register the project's noctalia.d.luau with luau-lsp."
    (when-let* ((file buffer-file-name)
                (root (locate-dominating-file file "noctalia.d.luau")))
      (setq-local luau-lsp-extra-definition-files
                  (cons (cons "noctalia"
                              (expand-file-name "noctalia.d.luau" root))
                        (seq-remove (lambda (entry)
                                      (equal (car-safe entry) "noctalia"))
                                    luau-lsp-extra-definition-files)))))

  (add-hook 'luau-mode-hook #'+luau-add-noctalia-definitions-h -90))
