# Pure-Janet JetBrains-style language intelligence for http.

(def- http-keywords ["GET" "POST" "PUT" "PATCH" "DELETE" "HEAD" "OPTIONS" "HTTP/1.1" "HTTP/2" "Authorization" "Content-Type" "Accept" "User-Agent"])
(def- http-stdlib ["application/json" "application/x-www-form-urlencoded" "multipart/form-data" "Bearer "])
(def- http-symbol-rules [["### " "module"] ["@" "variable"]])
(def- http-import-prefixes [])

(lang-intel/define "http"
  {:keywords http-keywords
    :completions (janet-intel/context-completions "http" http-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "http" buf path text http-symbol-rules http-import-prefixes))
    :hover (janet-intel/hover-with-ast "http")
    :inspections [(janet-intel/todo-inspection "http")
                  (janet-intel/trailing-ws-inspection "http")]
    :intentions [(janet-intel/flip-eq-intention "http")
                 (janet-intel/doc-comment-intention "http" "#")]})
