import pf.Worker
import study.Corpus
import Model
import Nav

## Parsing done off the page's thread, as roc-signals worker tasks (registered
## in View's program): a work's CoNLL-U (Luke's is 2.3 MB) and the 3.4 MB lemma
## index froze the page for seconds on a phone while they parsed, so a tap
## then did nothing. The page downloads them and hands the text to a worker.
Jobs := [].{

	## A downloaded work's passages.
	parse_work : Worker.Task(Model.WorkFiles, List(Corpus.Passage), Str)
	parse_work = Worker.task({ name: "lyceum.quest/study/parse-work", run!: |files| Corpus.parse_work(files.entry, files.conllu, files.units).map_ok(|parsed| parsed.sentences) })

	## `preload/lemmas.json`, with what the library computes from it once.
	decode_lemmas : Worker.Task(Str, Model.LemmaData, Str)
	decode_lemmas = Worker.task({ name: "lyceum.quest/study/decode-lemmas", run!: |text| Nav.decode_lemmas(text) })
}
