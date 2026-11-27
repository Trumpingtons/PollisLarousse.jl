# PollisLarousse.jl

An index of the articles of Pierre Larousse's encyclopaedic dictionaries, with the full text of each article, read from the scans of the [Internet Archive](https://archive.org), for [Pollis](https://pollis.org): the *Grand dictionnaire universel du XIXe siècle* (1866–1876) and its two supplements, of 1878 and 1890, the *Nouveau Larousse illustré* (1897–1904) and its supplement, and the volumes of the *Larousse du XXe siècle* printed by 1930.

The files are the package's two artifacts. Pkg downloads the index, about 8 MB, when the package is added or updated; the texts, about 250 MB, are downloaded the first time they are asked for:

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
| `id` | the article's number, by which `texts.parquet` gives its text, in the order of the works, their volumes and the text of each |
| `edition` | the work, as in the table above |
| `volume` | the volume |
| `item`, `page`, `end_page` | the item of the Internet Archive and the pages of its scan where the article starts and ends: `https://archive.org/details/<item>/page/n<page>`; no pages for the two volumes without a page index, the *Grand dictionnaire*'s fifth and its second supplement |
| `key` | the headword in the capital letters A to Z only, to look an article up in every work; a headword whose letters the scan read in lower case takes the key that another work has for it with those letters read as others, as AIGURANDE for `AIGUllANDE`, when that work's article begins with words of its own in common with it, but for the letters after the first capital of a name that the *Nouveau Larousse illustré* and its supplement print in lower case, which are as printed, as `ThaPSUS` for *Thapsus* |
| `headword` | the headword, as the scan reads it, but for a few that the scans of two works misread, each in its own way, which are as printed, as PYXIDIFÈRE for `PYXIDIRÈRE` and `PYXIDITÈRE`, BURGMÜLLER and PÆDONOME |
| `title` | the headword with the first names or the qualifier in brackets that follow it, as `DARWIN (Charles-Robert)` or `Humboldt (courant de)`, which tells apart the articles of one headword |
| `chars` | the length of the article's text in characters |

## texts.parquet

One row per article: its `id` and its `text`, a paragraph a line. The running heads and page numbers of the scan are left out, the words hyphenated at the end of a line are joined, and a paragraph cut by a page break is joined again. The figures and plates are not in the text: the pages of the scan show them.

## editions.parquet

One row per work: `edition`, `label`, `years`, `volumes`, `articles` and `chars`, the characters of all its articles.

## How the articles are found

A headword opens a paragraph in capitals, followed by a comma, a bracket (round, or square as the *Larousse du XXe siècle* prints its pronunciations), a full stop, its part of speech (`s. m.`, `adj.`, `v. a.`) or another name, as `TONKIN ou TONG-KING`; a headword that the scan read in lower case is taken when its part of speech follows it. The scan's figures for letters in a headword are read as the letters, as `TONK1N` for TONKIN and `ARI8TOL` for ARISTOL, and so are an I that it read in lower case between two capitals, as `ACHiMÈNE` and `ABlLDGAARD`, another letter, or two, that it read in lower case before two capitals, as `AFrABILITÉ`, `CoNSTANT DE REBECQUE` and `ArmONVILLE`, a last letter read in lower case, as `ABBATUCCt (Jacques-Pierre)`, and a first letter read in lower case, mostly for Æ, as `iECIDIE`, which the articles around it put under AE; a headword hyphenated at the end of its line is joined, as `TÉTRACÉTOHYDROCHLORANILI-` and `QUE adj.`; a part of speech read against the headword or with a comma is read, as `ÉCOURUEs. f.` and `TREILLE s, f.`; and a headword alone on its line takes the qualifier in brackets that opens the next, as `GRANDE - BRETAGNE ET D'IRLANDE` and `(royaume-uni de)`. The *Nouveau Larousse illustré* prints the names of people and places in lower case, followed by their first names in brackets, by a comma, or by their name in another language. The *Grand dictionnaire* and its supplements print in lower case the titles of works, followed by their qualifier in brackets, as `Darwin (VIE ET LETTRES DE CHARLES)`, or by their kind, as `Fille aux yeux d'or (la), roman`, or by their article in brackets and a comma, as `Cotiii rim (la), paroles d'Eugène de Lonlay` for the song *la Cachucha*, and the titles of events, followed by their year, as `Commune de Paris de 1871.` The article on a letter opens with the letter and its part of speech or its pronunciation, as `H, h, s. f.` or `D (dé`, also at the top of a page, which has no running head, and a letter misread as another, as `M s. t. dans l'ancien système` before NA, is the letter of the articles after it; where the scan did not read the letter, the article starts at its definition, as `[dé ou de] n. m. Lettre latine`, or at the first page whose running head opens with it, as `A — AAH-HOTEP`. A word of one letter followed by its part of speech is a headword too, as `À prép.` after `A (sans accent)`. The plate of alphabets that the *Grand dictionnaire* prints before each letter, its captions on a page of their own, `1 — Tiré d'un manuscrit de la Bibl. royale de Munich`, is in no article: the article before it ends there, and the article on the letter starts on the page after it, under the letter of the articles that follow, also where the scan misread its heading, as `Vf s. m.` for W, or ran it into the title page of the volume, as `E, É, È, ou Ê s. m.`

A paragraph that opens with a dash is a part of an article, a sense or a section, as `— Assemblée législative de 1849.` in ASSEMBLÉE, unless a headword in capitals follows the dash with a bracket, a comma or its part of speech, a mark that the scan read before it. Nor are the rows of the tables and bibliographies within articles headwords: a name followed by initials or a particle in brackets and a full stop, as `Courtois (C). Recherches techniques`, or by dot leaders, as `Belgique (1807) ......`. A title keeps the first names or the qualifier in brackets after its headword, not the pronunciation or the etymology printed there, as `(kla, té-ri-om')` or `(de parer, et glace)`.

Of the headwords found in a volume, the longest sequence in alphabetical order is kept, accents left out, which leaves out the running heads and the capitals within articles. Headwords out of that order are then taken back where the scan put them so: a run of five or more in order under the letters around them, as a page bound or scanned out of its place; a headword followed by its part of speech whose first or second letter the scan misread, as `ÉOYPTE` for ÉGYPTE, under the letters that put it in order, and Æ, which the scan reads as `A`, `J`, `X`, `«`, `&` or `/B`, as `jEGILOPS` and `&GIPAN`, under AE; a headword with letters read in lower case and one letter misread, as `AGniCOLA` for AGRICOLA, under the key of the article beside it; and, between two articles more than 40,000 characters apart, the title of a work or of an event under the first letter of one of them, as `Apolbicaira cl perruquier, opérette` for *Apothicaire et perruquier*, or a title most of whose letters the scan read as capitals, followed by a full stop, as `Ciicmiii u plu» court.` for *Chemin le plus court*, or a headword in capitals with a comma under the first two letters of one of them, as ALSACE-LORRAINE before `Al isce (la Légende d')`. In the *Nouveau Larousse illustré*, its supplement and the *Larousse du XXe siècle*, whose running heads name the first and last headwords of each page, an article of three pages or more ends at the top of a page whose running head names a headword after it, up to the next article's, read by the scan with one letter wrong at most: ÉGYPTE, whose headword the scan of the *Larousse du XXe siècle* did not read, and GRÈCE, whose running heads the scan of the *Nouveau Larousse illustré* read as `GREGE`.

A page that the scan read twice is read once. The lists at the ends of a volume, also alphabetical, such as its contributors, are left out: a page whose entries begin with three letters or more, a page set apart from the dictionary under other letters, entries under a letter with fewer than ten articles in the volume, the headwords after the last article that follow one another closely, and twenty entries or more at the end, most of them a short name followed by an occupation or a title followed by its author, as the contributors and the signed articles at the end of the third volume of the *Nouveau Larousse illustré*; a second alphabet of words with their parts of speech, the words added at the end of a supplement, is split as the volume is. The back matter after the last article is left out too, from a heading in capitals alone on its line, as `INDEX ALPHABÉTIQUES` or `AU LECTEUR`, or from the publishers' note signed `LES ÉDITEURS`, as the afterword at the end of the *Grand dictionnaire*; the articles before it under the last letter are kept, as ZUYLEN VAN NYEVELT, read `ZCYLEN`. An article runs to the next headword. Its text leaves out the running heads and page numbers, also where the scan read them within a column, as `AUTR 259`.

The text is the one the Internet Archive read from each scan: a headword misread by the scan may still be missing, so that its article runs into the one before, which then looks longer than it is; and titles may carry misread letters, as `AatJemblee nationale` for the *Assemblée nationale* of 1871. Some long articles are as printed: the first supplement of the *Grand dictionnaire* gives 22 pages to the Commune of 1871 and 12 to the *Appel au peuple*. The page of the scan shows each article as printed.

## Licence

The package code is MIT licensed. The index holds what is measured of each article, with the link to its scan, and the texts are those the Internet Archive read from the scans; the scans are those of the Internet Archive and of the libraries that hold the volumes, among them the Bibliothèque nationale de France.
