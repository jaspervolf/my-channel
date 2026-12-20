(define-module (jasper packages writing)
  #:use-module (guix packages)
  #:use-module (guix git-download)
  #:use-module (guix build-system qt)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (gnu packages compression)
  #:use-module (gnu packages cups)
  #:use-module (gnu packages gettext)
  #:use-module (gnu packages hunspell)
  #:use-module (gnu packages pkg-config)
  #:use-module (gnu packages qt))

(define-public focuswriter
  (package
    (name "focuswriter")
    (version "1.9.1")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/gottcode/focuswriter")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0nkii2sz0idr64a8002dpn2p7ip7sbv1l3r9p9xlwy3jdbsszga6"))))
    (build-system qt-build-system)
    (arguments
     (list #:tests? #f))               ; no test suite to run
    (native-inputs
     (list gettext-minimal pkg-config qttools))
    (inputs
     (list cups hunspell qtbase qtmultimedia zlib))
    (home-page "https://gottcode.org/focuswriter/")
    (synopsis "Simple, distraction-free word processor")
    (description
     "FocusWriter is a fullscreen word processor designed to be
distraction free.  It supports custom fonts, colors and backgrounds,
a live word count, optional auto-save and daily goals, and toolbars
that hide away while you write.")
    (license license:gpl3+)))
