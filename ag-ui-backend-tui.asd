(defsystem "ag-ui-backend-tui"
  :version "0.1.2"
  :description "AG-UI transcript reducer + optional tuition TUI (events only, no agent core)"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ((:version "ag-ui-protocol" "0.6.0")
               "ag-ui-protocol/client"
               "event-protocol"
               "event-backend-libuv"
               "http-protocol"
               "http-backend-async")
  :properties (:cl-repo (:ci (:with ("dissect"))))
  :serial t
  :pathname "src"
  :components ((:file "package")
               (:file "transcript")
               (:file "runtime"))
  :in-order-to ((test-op (test-op "ag-ui-backend-tui/tests"))))

(defsystem "ag-ui-backend-tui/tuition"
  :version "0.1.0"
  :description "Tuition TEA paint for ag-ui-backend-tui (optional; not in default test-op)"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ("ag-ui-backend-tui" "tuition")
  :serial t
  :pathname "src"
  :components ((:file "tuition-package")
               (:file "program")))

(defsystem "ag-ui-backend-tui/demo"
  :version "0.2.0"
  :description "Interactive AG-UI TUI demo (ai-agent → encoder → tuition)"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ("ag-ui-backend-tui"
               "ag-ui-backend-tui/tuition"
               (:version "ai-agent-protocol" "0.11.0")
               (:version "ai-agent-protocol/ag-ui" "0.3.0")
               "llm-protocol"
               "json-protocol"
               "json-backend-jzon"
               "bordeaux-threads")
  :properties (:cl-repo (:ci (:with ("http-encoding-brotli" "http-encoding-zstd"))))
  :serial t
  :pathname "src"
  :components ((:file "demo-package")
               (:file "demo"))
  :in-order-to ((test-op (test-op "ag-ui-backend-tui/demo/tests"))))

(defsystem "ag-ui-backend-tui/tests"
  :depends-on ("ag-ui-backend-tui" (:version "rove" "0.15.1") (:version "rove-fixtures" "0.1.2"))
  :pathname "tests"
  :serial t
  :components ((:file "package")
               (:file "transcript-test"))
  :perform (test-op (o c)
             (unless (symbol-call :rove :run c)
               (error "tests failed for ~A" (component-name c)))))

(defsystem "ag-ui-backend-tui/demo/tests"
  :depends-on ("ag-ui-backend-tui/demo" (:version "rove" "0.15.1") (:version "rove-fixtures" "0.1.2"))
  :pathname "tests"
  :serial t
  :components ((:file "demo-package")
               (:file "demo-test"))
  :perform (test-op (o c)
             (unless (symbol-call :rove :run c)
               (error "tests failed for ~A" (component-name c)))))
