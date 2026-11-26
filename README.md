# PollisLarousse.jl

An index of the articles of Pierre Larousse's encyclopaedic dictionaries, with the full text of each article, read from the scans of the [Internet Archive](https://archive.org), for [Pollis](https://pollis.org): the *Grand dictionnaire universel du XIXe siècle* (1866–1876) and its two supplements, of 1878 and 1890, the *Nouveau Larousse illustré* (1897–1904) and its supplement, and the volumes of the *Larousse du XXe siècle* printed by 1930.

The files are the package's two artifacts. Pkg downloads the index, about 7 MB, when the package is added or updated; the texts, about 250 MB, are downloaded the first time they are asked for:

```julia
using PollisLarousse
PollisLarousse.articles()  # the path of articles.parquet
PollisLarousse.editions()  # the path of editions.parquet
PollisLarousse.texts()     # the path of texts.parquet, downloaded the first time
```

## The works

| `edition` | Work | Years | Volumes |
|---|---|---|---|
| `GDU` | *Grand dictionnaire universel du XIXe siècle* | 1866–1876 | 1 to 15 |
| `GDU-S1` | its first supplement | 1878 | 16 |
| `GDU-S2` | its second supplement | 1890 | 17 |
| `NLI` | *Nouveau Larousse illustré* | 1897–1904 | 1 to 7 |
| `NLI-S` | its supplement | 1906 | 8 |
| `L20` | *Larousse du XXe siècle* | 1928–1933 | 2 (C–D, 1929) and 3 (E–H, 1930) |

The *Grand dictionnaire* is read from the scans of the Bibliothèque nationale de France on the Internet Archive. Of the *Larousse du XXe siècle*, only the volumes printed by 1930 that the Archive lends to no one are here; the item `larousseduxxesie0006paug` is its second volume, as its title page says.

## articles.parquet

One row per article of each work.

| Column | |
|---|---|
| `id` | the article's number, by which `texts.parquet` gives its text |
| `edition` | the work, as in the table above |
| `volume` | the volume |
| `item`, `page`, `end_page` | the item of the Internet Archive and the pages of its scan where the article starts and ends: `https://archive.org/details/<item>/page/n<page>`; no pages for the two volumes without a page index, the *Grand dictionnaire*'s fifth and its second supplement |
| `key` | the headword in the capital letters A to Z only, to look an article up in every work |
| `headword` | the headword, as the scan reads it |
| `title` | the headword with the first names or the qualifier in brackets that follow it, as `DARWIN (Charles-Robert)` or `Humboldt (courant de)`, which tells apart the articles of one headword |
| `chars` | the length of the article's text in characters |

## texts.parquet

One row per article: its `id` and its `text`, a paragraph a line. The running heads and page numbers of the scan are left out, the words hyphenated at the end of a line are joined, and a paragraph cut by a page break is joined again. The figures and plates are not in the text: the pages of the scan show them.

## editions.parquet

One row per work: `edition`, `label`, `years`, `volumes`, `articles` and `chars`, the characters of all its articles.

## How the articles are found

A headword opens a paragraph in capitals, followed by a comma, a bracket, a full stop or its part of speech (`s. m.`, `adj.`, `v. a.`). The *Nouveau Larousse illustré* prints the names of people and places in lower case, followed by their first names in brackets or by a comma, and the *Grand dictionnaire* the titles of works, followed by their qualifier in brackets, as `Darwin (VIE ET LETTRES DE CHARLES)`. Of the headwords found in a volume, the longest sequence in alphabetical order is kept, accents left out, which leaves out the running heads and the capitals within articles. The lists at the ends of a volume, also alphabetical, such as its contributors, are left out: a page whose entries begin with three letters or more, a page set apart from the dictionary under other letters, and entries under a letter with fewer than ten articles in the volume. An article runs to the next headword.

The text is the one the Internet Archive read from each scan: a headword misread by the scan may be missing, so that its article runs into the one before, as the *Grand dictionnaire*'s PASTEUR (Louis) runs into PASTICHE, read as PA3TIGHE; and titles may carry misread letters. The page of the scan shows each article as printed.

## Licence

The package code is MIT licensed. The index holds what is measured of each article, with the link to its scan, and the texts are those the Internet Archive read from the scans; the scans are those of the Internet Archive and of the libraries that hold the volumes, among them the Bibliothèque nationale de France.
