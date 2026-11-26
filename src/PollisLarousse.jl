"""
	PollisLarousse

An index of the articles of Pierre Larousse's encyclopaedic dictionaries, from the Grand dictionnaire universel du XIXe
siècle (1866–1876) and its supplements of 1878 and 1890 to the Nouveau Larousse illustré (1897–1904) and its supplement,
and the volumes of the Larousse du XXe siècle printed by 1930, read from the scans of the Internet Archive, and the full
text of each article: for each article, its work, volume, pages, headword, title and length in characters. The index is
this package's artifact, downloaded by Pkg when the package is added or updated; the texts are a second artifact,
downloaded the first time `texts()` is called.

```julia
using PollisLarousse, DuckDB
con = DBInterface.connect(DuckDB.DB)
DBInterface.execute(con, "SELECT id, edition, title, chars FROM '\$(PollisLarousse.articles())' WHERE key = 'DARWIN'")
DBInterface.execute(con, "SELECT text FROM '\$(PollisLarousse.texts())' WHERE id = 44881")
```
"""
module PollisLarousse

using Artifacts, LazyArtifacts

"""
The Parquet file of the articles, a row per article of each work: `id` (by which `texts()` gives its text), `edition`
(the work: `GDU`, `GDU-S1`, `GDU-S2`, `NLI`, `NLI-S` or `L20`), `volume`, `item` (the Internet Archive item of the
scan), `page` and `end_page` (the pages of the scan where the article starts and ends, linked as
`https://archive.org/details/<item>/page/n<page>`), `key` (the headword in the capital letters A to Z only, to look it
up), `headword`, `title` (the headword with the first names or the qualifier in brackets that follow it) and `chars`.
"""
articles() = joinpath(artifact"larousse", "articles.parquet")

"""The Parquet file of the works, a row per work: `edition`, `label`, `years`, `volumes`, `articles` and `chars`."""
editions() = joinpath(artifact"larousse", "editions.parquet")

"""
The Parquet file of the texts, a row per article: its `id` in `articles()` and its `text`, a paragraph a line, as the
Internet Archive read it from the scan. It is downloaded the first time it is asked for, about 250 MB.
"""
texts() = joinpath(artifact"larousse_texts", "texts.parquet")

end
