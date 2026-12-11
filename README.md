# LaTeX memoir class
    
Memoir is a flexible class for typesetting poetry, fiction,  
non-fiction and mathematical works as books, reports, articles or
manuscripts. Documents can use 9pt, 10pt, 11pt, 12pt, 14pt, or 17pt as the
normal fontsize and, if you have scalable fonts, 20pt, 25pt, 30pt, 36pt,
48pt, or 60pt sizes, or even larger. Many methods are provided to let 
you create your particular design. The class incorporates over 30 of the 
more popular packages.


WORD OF ADVISE: It is not recommended to manually update memoir into
an old LaTeX installation. Not all changes are compatible with older
un-updated LaTeX systems and we often make no attempt to be backwards
compatible. Instead we assume that users use updated memoir with an
updated LaTeX installation.


  
  -------------------------------------------------------------------

```
    Author: Peter Wilson (Herries Press)
    Copyright 2001--2010 Peter R. Wilson
    Copyright 2011--2026 Lars Madsen
    Copyright 2026--     LaTeX Team
    Maintainer:LaTeX Team  https://github.com/LaTeX-Package-Repositories/memoir/issues
   
    This work may be distributed and/or modified under the
    conditions of the LaTeX Project Public License, either
    version 1.3c of this license or (at your option) any 
    later version.
    The latest version of the license is in
       http://www.latex-project.org/lppl.txt
    and version 1.3c or later is part of all distributions of
    LaTeX version 2008/05/04 or later.
   
    This work has the LPPL maintenance status "maintained".
   
  
    This work consists of the files:
  README.md (this file)
  CHANGELOG.md
  memoir.dtx
  memoir.ins
  mempatch.dtx
  mempatch.ins
    and the derived files 
  memoir.cls 
  mem9.clo
  mem10.clo
  mem11.clo
  mem12.clo
  mem14.clo 
  mem17.clo
  mem20.clo
  mem25.clo
  mem30.clo
  mem36.clo
  mem48.clo
  mem60.clo
  memhfixc.sty
  basic.gst.
```

------------------------------------------------------------------- 
  
  
The distribution consists of the following files:

```
  README.md           (this file)
  CHANGELOG.md
  memoir.(dtx|ins)   Class source and installation files
  mempatch.(dtx|ins) Source and installation for patch files
  memhfixc.sty       Patch file for hyperref package
  memman.tex         LaTeX source for the user manual
                      (requires the memoir class and the alltt,
                       fixltx2e, layouts, graphicx, and url packages for 
                       processing)
  memman.pdf         User manual in PDF
  memmanadd.pdf      Addendum (in PDF) to the User Manual (if required)
  memsty.sty         Style file for (memman|memmanadd).tex
  memnoidxnum.tex    Some default indexed elements for memman.tex
  memfonts.sty       Palatino/CMR(lmodern) font mix
  memlays.sty        Additional diagrammatic layouts
  titlepages.sty     Assorted title page definitions
  anvil2.mps         Herries Press logo
  memman.ist         MakeIndex style file for (memman|memmanadd).tex
  memman.gst         MakeIndex style file for (memman|memmanadd) glossary
  trims-example.tex  Example file showcasing the four types of trimmarks 
                     supported by memoir, a PDF version of this is needed 
                     to build the manual
 ```
 
To  manually install the package:

* run: latex memoir.ins (which will generate memoir.cls, 
                           a set of mem*.clo files,
                           and basic.gst for MakeIndex glossary files)
    run: latex mempatch.ins (which will generate memhfixc.sty and mempatch.sty)			 
* Move memoir.cls, the mem*.clo files and any mem*.sty file to locations 
    where LaTeX will find them (typically in a local texmf tree at 
    /tex/latex/memoir) and refresh the file database. 
    See the https://texfaq.org/ for more information on this.
  
  However, it is always recommended that you update your LaTeX
  installation, instead of attempting to manually install a Package or
  Class. Nowadays both MikTeX and TeXLive based systems provide update
  facilities. (Though, note that LaTeX provided by a Linux distribution
  does not).
  
  To read the commented source code
  
* run: (pdf)latex memoir.dtx
         For an index run: makeindex -s gind.ist memoir
* run: (pdf)latex memoir.dtx
* Print the result for a hardcopy of the documented code (which consists
    of nearly 500 pages)
  
  To process memman.tex (if you really want to do this and not just use 
  memman.pdf as supplied)
* Make sure you can use the memoir class and the alltt, fixltx2e,
    layouts, graphicx, comment, and url (and perhaps some more) packages.
* Make sure you have memman.ist, and memman.gst, they are a part of the 
    memoir documentation files
  
* Run: pdflatex trims-example.tex
* Run (pdf)latex twice on memman.tex
* For an index run: makeindex -s memman.ist memman
* For an index of first lines run: makeindex lines
* For a glossary run: makeindex -s memman.gst -o memman.gls memman.glo
* Run (pdf)latex twice more on memman.tex
* Print the manual
    
  (it is preferable to use pdflatex as the graphics from 
  trims-example.tex will otherwise be ignored)
