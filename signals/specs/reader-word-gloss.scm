(test "Reader — without glosses or morphology the Greek reads on, and tapping a word shows its gloss"
  (setup
    (initial-location "/signals/#/demo/read/1.2"))
  (steps
    (change (test-id "store") "{\"id\":\"reader-layers:2\",\"ok\":true,\"value\":{\"key\":\"reader-layers\",\"value\":{\"glosses\":false,\"morphology\":false,\"translation\":false}},\"now\":1762905600000}")
    (expect-attr (test-id "store") "data-request" "[{\"id\":\"theme:1\",\"operation\":\"get\",\"store\":\"metadata\",\"key\":\"theme\"},{\"id\":\"reader-layers:2\",\"operation\":\"get\",\"store\":\"metadata\",\"key\":\"reader-layers\"},{\"id\":\"positions:3\",\"operation\":\"get\",\"store\":\"metadata\",\"key\":\"positions\"},{\"id\":\"settings:4\",\"operation\":\"get\",\"store\":\"metadata\",\"key\":\"review-settings\"},{\"id\":\"scope:5\",\"operation\":\"get\",\"store\":\"metadata\",\"key\":\"today-scope\"},{\"id\":\"reading-goals:6\",\"operation\":\"get\",\"store\":\"metadata\",\"key\":\"reading-goals\"},{\"id\":\"known-words:7\",\"operation\":\"get\",\"store\":\"metadata\",\"key\":\"known-words\"},{\"id\":\"progress:8\",\"operation\":\"getAll\",\"store\":\"progress\"},{\"id\":\"cached-corpus:9\",\"operation\":\"get\",\"store\":\"metadata\",\"key\":\"cached-corpus\"}]")
    (change (test-id "store") "{\"id\":\"progress:8\",\"ok\":true,\"value\":[],\"now\":1762905600000}")
    (stub-http "manifest" :url "/preload/corpora.json" :status 200 :body "{\"version\":1,\"corpora\":[{\"id\":\"demo\",\"title\":\"Demo Work\",\"path\":\"corpora/demo.conllu\",\"unitsPath\":\"corpora/demo.units.json\",\"passages\":[\"1.1\",\"1.2\",\"1.3\"],\"source\":{\"name\":\"Test source\",\"url\":\"https://example.org\",\"commit\":\"abc\",\"license\":\"CC BY-SA 4.0\",\"edition\":\"Test edition\"}}]}")
    (run-effect 1)
    (stub-http "corpus" :url "/preload/corpora/demo.conllu" :status 200 :body "# sent_id = 1\n1\tλόγος\tλόγος\tn\tn-s---mn-\tCase=n|Number=s|Gender=m\t0\tSBJ\t_\tt_1|gloss=word\n2\t,\t,\tu\tu--------\t_\t1\tAuxX\t_\tt_2|gloss=,\n3\tἦν\tεἰμί\tv\tv3siia---\t_\t0\tPRED\t_\tt_3|gloss=was\n\n# sent_id = 2\n1\tθεός\tθεός\tn\tn-s---mn-\t_\t0\tSBJ\t_\tt_4|gloss=God\n\n# sent_id = 3\n1\tἀρχῇ\tἀρχή\tn\tn-s---fd-\t_\t0\tADV\t_\tt_5|gloss=beginning\n\n")
    (run-effect 2)
    (stub-http "units" :url "/preload/corpora/demo.units.json" :status 200 :body "[{\"ref\":\"1.1\",\"label\":\"1:1\",\"literal\":\"word, was\",\"prose\":\"There was the word\",\"tokens\":[\"t_1\",\"t_2\",\"t_3\"]},{\"ref\":\"1.2\",\"label\":\"1:2\",\"literal\":\"God\",\"prose\":\"It was God\",\"tokens\":[\"t_4\"]},{\"ref\":\"1.3\",\"label\":\"1:3\",\"literal\":\"in beginning\",\"prose\":\"In the beginning\",\"tokens\":[\"t_5\"]}]")
    (run-effect 3)
    ; A worker parses the downloaded work.
    (run-effect 5)
    (change (test-id "store") "{\"id\":\"draft:10\",\"ok\":true,\"value\":null,\"now\":1762905600000}")
    ; The stored layers are all off: plain Greek, no translations.
    (expect-attr (role button :name "Glosses") "aria-pressed" "false")
    (expect-absent (text "There was the word") :never-drawn)
    (expect-absent (text "nom sg m") :never-drawn)
    (expect-attr (role button :name "λόγος") "class" "reader-token")
    (click (role button :name "λόγος"))
    (expect-attr (text "word") "role" "tooltip")
    (expect-attr (test-id "passage-1") "class" "reader-sentence is-current")
    (expect-text (text "1:1 · 1 / 3") "1:1 · 1 / 3")
    (expect-current-location "/signals/#/demo/read/1.1")
    ; Another word moves the gloss; tapping it again hides it.
    (click (role button :name "ἦν"))
    (expect-absent (text "word"))
    (expect-attr (text "was") "role" "tooltip")
    (click (role button :name "ἦνwas"))
    (expect-absent (text "was"))
  )
)
