;;; Start
(scroll-bar-mode -1)
(tool-bar-mode -1)
(menu-bar-mode -1)
(setq inhibit-startup-screen t)
(setq visible-bell t)
 (setq custom-safe-themes t)

(package-refresh-contents)

(setq custom-file "~/.emacs.d/custom.el")
(load custom-file 'noerror 'nomessage)

(setq make-backup-files nil)

(add-to-list 'default-frame-alist '(top . 0))
(add-to-list 'default-frame-alist '(left . 0))

(setq ido-everywhere t)
(setq ido-enable-flex-matching t)
(ido-mode t)

(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)
(line-number-mode t)
(column-number-mode t)

;; vanilla settings
(setq
 ;; Edit settings
 org-auto-align-tags nil
 org-tags-column 0
 org-catch-invisible-edits 'show-and-error
 org-special-ctrl-a/e t
 org-insert-heading-respect-content t
 ;; Org stylings
 org-hide-emphasis-markers t
 ;; org-use-sub-superscripts t
 ;; org-export-with-sub-superscripts t
 org-startup-indented t
 org-agenda-tags-column 0
 org-ellipsis "⤵"
 org-src-lang-modes '(("jsx" . rjsx))
 org-src-fontify-natively t
 org-src-tab-acts-natively t
 org-hide-block-startup nil
 org-pretty-entities t
 )

;; (setq
;;  shell-file-name "powershell"
;;  explicit-shell-file-name "powershell"
;;  explicit-powershell.exe-args '("-NoExit" "-Command")
;;  shell-command-switch "-Command")
;; (setenv "SHELL" "powershell")

(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)
(setq c-set-style "k&r")
(setq c-basic-offset 4)

(recentf-mode 1)
(setq recentf-max-menu-items 30)

;; Whitespace Mode
;; (setq whitespace-line-column 129)
;; ( add-hook 'mode-hook ( lambda () (whitespace-mode 1) ) )
;; (setq whitespace-style '(face tabs spaces trailing lines-tail space-mark tab-mark newline newline-mark))
;; (setq whitespace-style '(face tabs spaces trailing lines-tail space-mark newline))

;; Apply the color to the whitespace faces
;; (defun at/update-whitespace ()
;;   "Updating whitespace color after setting color theme"
;;   (interactive)
;;   (let ((foreground-color (format "#%06x" (if (<
;;                                                (string-to-number (substring (face-attribute 'default :background) 1) 16)
;;                                                (string-to-number (substring "#bbbbbb" 1) 16))
;;                                               (+
;;                                                (string-to-number (substring (face-attribute 'default :background) 1) 16)
;;                                                (string-to-number (substring "#151515" 1) 16))
;;                                             (-
;;                                              (string-to-number (substring (face-attribute 'default :background) 1) 16)
;;                                              (string-to-number (substring "#151515" 1) 16))))))
;;     (face-spec-set 'whitespace-space `((t (:foreground ,foreground-color :background nil))))
;;     (face-spec-set 'whitespace-newline `((t (:foreground ,foreground-color :background nil))))
;;     (face-spec-set 'whitespace-tab `((t (:foreground ,foreground-color :background nil ))))
;;     (face-spec-set 'whitespace-trailing `((t (:foreground ,foreground-color :background ,foreground-color))))
;;     )
;;   )

(global-set-key (kbd "C-c j") 'windmove-left)
(global-set-key (kbd "C-c l") 'windmove-right)
(global-set-key (kbd "C-c i") 'windmove-up)
(global-set-key (kbd "C-c k") 'windmove-down)
(global-set-key (kbd "M-n") 'forward-paragraph)
(global-set-key (kbd "M-p") 'backward-paragraph)
;; (global-set-key (kbd "M-A") 'mark-end-of-sentence)

(global-set-key (kbd "C-'") 'just-one-space)
(global-set-key (kbd "C-c C-e") 'eval-buffer)
(global-set-key (kbd "C-c m") 'compile)
(global-set-key (kbd "C-c f r") 'recentf-open-files)
(global-set-key (kbd "C-c f e") (lambda () (interactive) (find-file "~/.emacs.d/init.el")))
(global-set-key (kbd "C-;") 'imenu)
(global-set-key (kbd "C-c q") 'query-replace)
(global-set-key (kbd "C-c p") 'forward-list)
(global-set-key (kbd "C-c r") 'backward-list)


;; (set-face-attribute 'default nil :family "BlexMono Nerd Font Medium" :height 90)
;; (set-face-attribute 'default nil :family "Fira Code Retina" :height 90)
;; (set-face-attribute 'default nil :family "Input" :height 100)
;; (set-face-attribute 'default nil :family "Hack Nerd Font Mono" :height 90)
;; (set-face-attribute 'default nil :family "JetBrains Mono Light" :height 90)
(set-face-attribute 'default nil :family "Iosevka NFM Light" :height 100)

(defun ant/set_font_blex ()
  (interactive)
  (set-frame-font "BlexMono Nerd Font Medium-9" nil t) )

(defun ant/set_font_iosevka ()
  (interactive)
  (set-frame-font "Iosevka NFM-10"))

(defun ant/set_font_input ()
  (interactive)
  (set-frame-font "Input-10"))

(defun ant/load_dark_theme ()
  "load dark theme; currently modus-vivendi"
  (interactive)
  (mapc #'disable-theme custom-enabled-themes)
  (enable-theme 'modus-vivendi))

(defun ant/load_light_theme ()
  "Load light theme; currently leuven"
  (interactive)
  (mapc #'disable-theme custom-enabled-themes)
  (enable-theme 'leuven))

;;; -------------- package section --------------------------------------------
;; (require 'package)
;; (setq package-archives '(("melpa" . "https://melpa.org/packages/")
;;                          ("org" . "https://orgmode.org/elpa/")
;;                          ("elpa" . "https://elpa.gnu.org/packages/")))
;; (package-initialize)

(require 'package)
(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("org"   . "https://orgmode.org/elpa/")
        ("elpa"  . "https://elpa.gnu.org/packages/") ))
(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(unless (package-installed-p 'use-package)
   (package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure t)

;; -------------------- packages ------------------------------- ;;
(use-package which-key)
(use-package smartparens
  :config
  (smartparens-global-mode))
(use-package multiple-cursors)
(use-package magit)
(use-package rainbow-delimiters)

(use-package glsl-mode
  :ensure t)

(use-package powershell
  :ensure t)

(use-package web-mode
  :config
  (add-to-list 'auto-mode-alist '("\\.vue\\'" . web-mode)))

""

(use-package smex
  :bind( ("M-x" . smex)
         ("M-X" . smex-major-mode-command) ) )

(use-package yasnippet
  :init
  (yas-global-mode)
  :bind ( ("C-c y e" . yas-expand) ) )

(use-package web-mode
  :config
  (add-to-list 'auto-mode-alist '("\\.vue\\'" . web-mode)) )

(add-to-list 'load-path "~/.emacs.d/packages/odin-mode/")
(require 'odin-mode)
(add-to-list 'auto-mode-alist '("\\.odin\\'" . odin-mode))

(use-package company
  :config
  (add-hook 'after-init-hook 'global-company-mode) )

;; (use-package emacsql :ensure t)
(if (not (file-directory-p "~/roamer"))
    (make-directory "~/roamer"))
(use-package org-roam
  :init
  (setq org-roam-database-connector 'emacsql)
  :bind( ("C-c n f" . org-roam-node-find)
         ("C-c n i" . org-roam-node-insert)
         ("C-c d t" . org-roam-dailies-capture-today)
         ("C-c d g t" . org-roam-dailies-goto-today) )
  :custom
  (org-roam-capture-templates
        '(("m" "main" plain "%?"
           :if-new
           (file+head "main/%<%Y%m%d%H%M%S>-${slug}.org" "#+TITLE: ${title}\n#+FILETAGS: :main:\n")
           :unnarrowed t)
          ("r" "reference" plain "%?"
           :if-new
           (file+head "reference/%<%Y%m%d%H%M%S>-${slug}.org" "#+TITLE: ${title}\n#+FILETAGS: :reference:\n")
           :unnarrowed t)
          ("d" "default" plain "%?"
           :if-new
           (file+head "%<%Y%m%d%H%M%S>-${slug}.org" "#+TITLE: ${title}\n#+FILETAGS: :default:\n")
           :unnarrowed t)
          ))
  (org-roam-dailies-capture-templates
        '(("d" "default" entry
           "\n* %<%H:%M:%S, %m-%d-%Y>: %?"
           :if-new (file+head "%<%m-%d-%Y>.org"
                              "#+title: %<%m-%d-%Y>\n"))))
  :config
  (setq org-roam-node-display-template "${tags: 10} ${title:*}")
  (setq org-roam-directory (file-truename "~/roamer"))
  (setq org-roam-dailies-directory "journal/")
  (setq org-roam-completion-everywhere t)
  (org-roam-db-autosync-mode 1))


(use-package org-modern
  :config
  (add-hook 'org-mode-hook #'org-modern-mode)
  (add-hook 'org-agenda-finalize-hook #'org-modern-agenda)
  (global-org-modern-mode 1)
  (setq org-modern-star 'replace)
  (setq org-modern-replace-stars (list (string #x2B24)
                                       (string #x2B55)
                                       (string #x25C9)
                                       (string #x273A)
                                       (string #x273F)
                                       (string #x26AB) ))
  (setq org-modern-list '((?+ . "↳") (?- . "‣") (?* . "•"))) )

(use-package ligature
  :config
  (ligature-set-ligatures 'prog-mode '("->" ">=" "<=" "==" "!=" ">>" "<<"))
  (global-ligature-mode t))

(use-package move-text
  :bind ( ("M-N" . move-text-down)
          ("M-P" . move-text-up) ) )

(use-package racket-mode
  :mode ("\\.rkt\\'" . racket-mode)
  :hook (racket-mode . racket-xp-mode))
;;----------------------------------------------------------------------------------------------------
(load-theme 'modus-vivendi)
(put 'downcase-region 'disabled nil)
(put 'upcase-region 'disabled nil)

