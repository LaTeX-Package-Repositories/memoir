
module = "memoir"

version = "v3.9.2"
versiondate = "2026-12-21"

textfiles    = {"README.md","CHANGELOG.md","DEPENDS.txt"}
installfiles = {"*.clo","*.cls","*.sty"}
sourcefiles  = {"*.dtx", "*.ins"}
typesetfiles = {"memoir.dtx"}


checkruns=2

checkengines={"pdftex","luatex"}
stdengine="pdftex"


-- building the manual
function docinit_hook ()

-- concatenate parts to build memman.tex

defout = io.write()
defin  = io.input()

local mansections = {
  "preamble.tex", -- input
  "preamble2.tex", -- additional preamble lines derived from ctan release
  "intro.tex", -- input
  "maintainer-remarks.tex",
  "preface.tex",
  "intro-8.tex",
  "terminology.tex",
  "memman-public.tex", -- additional preamble lines derived from ctan release (cf memman-master.tex)
  "start-off.tex",
  "memman-ruled.tex", -- additional lines derived from ctan release
  "laying-out-page.tex",
  "text-and-fonts.tex",
  "titles.tex",
  "abstracts.tex",
  "document-divisions.tex",
  "pagination-and-headers.tex",
  "paragraphs-and-lists.tex",
  "content-lists.tex",
  "floats-and-captions.tex",
  "rows-and-columns.tex",
  "page-notes.tex",
  "decorative-text.tex",
  "poetry.tex",
  "boxes-verbatims-and-files.tex",
  "cross-referencing.tex",
  "backmatter.tex",
  "miscellaneous.tex",
  "for-package-users.tex",
  "an-example-book-design.tex",
  "memman-ruled2.tex", -- additional lines derived from ctan release
  "an-example-thesis-design.tex",
  "memman-appendix.tex", -- additional lines derived from ctan
  "packages-and-macros.tex", -- renamed from packages-and-maros
  "showcases.tex",
  "sniplets.tex",
  "pictures.tex",
  "latex-and-tex.tex",
  "the-terrors-of-errors.tex",
  "comments.tex",
  "backend.tex", -- input
  "memman-enddocument.tex" -- additional lines derived from ctan release
}


mkdir("build/doc")

man = io.open("build/doc/memman.tex","w+")
io.output(man)
io.close(man)
man = io.open("build/doc/memman.tex","a")
io.output(man)

local sec

for _, sec in ipairs(mansections) do

  f = io.open("doc-split-src/" .. sec,"r")

  io.input(f)
  copyline=false

  for secline in io.lines() do
	if secline:match("%%#%% extstart") then
      print("start " .. sec)
      copyline=true
    end
    if copyline then
      io.write(secline)
      io.write("\n")
    end
    if secline:match("%%#%% extend") then
      copyline=false
    end

  end

  io.close(f)

end

io.close(man)
-- reset default input/output
io.output(defout)
io.input(dein)

-- end build of meman.tex

-- copy current class here (perhaps we could build in unpacked instead)

cp("*.cls","build/unpacked","build/doc")
cp("*.clo","build/unpacked","build/doc")
cp("*.sty","build/unpacked","build/doc")

-- copy manual inputs and styles
cp("trims-example.tex", "doc-split-src", "build/doc")
cp("*.sty",             "doc-split-src", "build/doc")
cp("memnoidxnum.tex",   "doc-split-src", "build/doc")
cp("anvil2.mps",        "doc-split-src", "build/doc")
cp("*.ist",             "doc-split-src", "build/doc")
cp("*.gst",             "doc-split-src", "build/doc")
cp("memrefs.bib",       "doc-split-src", "build/doc")

-- New build for setpage-example without Make and pdftk
cp("setpage-example.tex",      "doc-split-src", "build/doc")
cp("setpage-example-base.tex", "doc-split-src", "build/doc")

lfs.chdir("build/doc")

for _, p in
  ipairs({"setpagebl", "setpageml", "setpagetl", "setpagetm", "setpagetr", "setpagemr", "setpagebr", "setpagebm", "setpagecc"})
do
-- quote backslash to avoid commandline differences on Windows
  os.execute('pdflatex -jobname=' .. p .. '-ex "^^5cdef^^5ctmp{' .. p .. '}^^5cinput{setpage-example-base}"')
end
os.execute("pdflatex setpage-example")

-- trims example
os.execute("pdflatex trims-example")

-- start main manual
os.execute("pdflatex memman")
os.execute("pdflatex memman")
os.execute("bibtex memman")
os.execute("makeindex -s memman.ist memman")
os.execute("makeindex -o lines.ind lines.idx")
os.execute("makeindex -s memman.gst -o memman.gls memman.glo")
os.execute("pdflatex memman")
os.execute("pdflatex memman")

-- copy manual to top level
cp("memman.pdf", ".", "../..")

lfs.chdir("../..")

-- copy to ctan distrib
mkdir("build/distrib/ctan/memoir/doc-src")
cp("memman.pdf",     "build/doc","build/distrib/ctan/memoir")
cp("memman.tex",     "build/doc","build/distrib/ctan/memoir/doc-src")
cp("memnoidxnum.tex","build/doc","build/distrib/ctan/memoir/doc-src")
cp("trims-example.tex","build/doc","build/distrib/ctan/memoir/doc-src")
cp("*.ist",          "build/doc","build/distrib/ctan/memoir/doc-src")
cp("*.bib",          "build/doc","build/distrib/ctan/memoir/doc-src")
cp("*.gst",          "build/doc","build/distrib/ctan/memoir/doc-src")
cp("*.sty",          "doc-split-src","build/distrib/ctan/memoir/doc-src")
cp("*.mps",          "build/doc","build/distrib/ctan/memoir/doc-src")
cp("setpage-example.pdf",   "build/doc","build/distrib/ctan/memoir/doc-src")

-- end of docinit_hook
 return 0
end


-- upload

uploadconfig = {
 pkg = "memoir",
 version = version .. " " .. versiondate,
 author = "LaTeX Project",
 license = "lppl1.3c",
 summary = "Typeset fiction, non-fiction and mathematical books",
 ctanPath = "/macros/latex/contrib/memoir",
 repository = "https://github.com/LaTeX-Package-Repositories/memoir",
 bugtracker = "https://github.com/LaTeX-Package-Repositories/memoir/issues",
 uploader = "LaTeX Project",
 email = "latex-team@latex-project.org",
 update = true ,
 description = [[
The memoir class is for typesetting poetry, fiction, non-fiction, and
mathematical works.

Permissible document base font sizes range from 9 to 60pt. There is a
range of page-styles and well over a dozen chapter-styles to choose
from, as well as methods for specifying your own layouts and
designs. The class also provides the functionality of over thirty of
the more popular packages, thus simplifying document sources.

Users who wish to use the hyperref package, in a document written with
the memoir class, should also use the memhfixc package (part of this
bundle). Note, however, that any current version of hyperref actually
loads the package automatically if it detects that it is running under
memoir.
]],
}

if options["target"] == "upload" then
  uname=shell('git config --get user.name')
  uploadconfig.note="Uploaded by " .. uname

  local changelog = file_contents("CHANGELOG.md")
  if changelog:find("### Changes (" .. versiondate ..")",0,"plain") then
  local _,_,thisann = changelog:find("\n(### Changes.-)\n### Changes")
  uploadconfig.announcement = "Update to "  .. module .. ":\n" .. thisann
  else
  print("\nNo change log entry!\n")
  error()
  end
end



---

tagfiles = {
            "memoir.dtx",
            "build.lua"
           }


function update_tag (file,content,tagname,tagdate)
 if string.match (file, "memoir%.dtx$" ) then
  content = string.gsub (content,
                         "%% \\title{The \\LaTeX\\ \\Lpack{memoir} class",
                         "%% \\def\\fileversion{" .. tagname .. "}          \\def\\filedate{" .. tagdate .. "}" ..
			  "\n%% \\title{The \\LaTeX\\ \\Lpack{memoir} class"
			 )
  content = string.gsub(content,
              "%%<class>  %[%d%d%d%d.%d%d.%d%d v[%S]*",
              "%%<class>  [" .. tagdate .. " " .. tagname
	      )
  content = string.gsub(content,
              "%%<class>\\newcommand\\memversion{.-}",
              "%%<class>\\newcommand\\memversion{" .. tagname .. ", " .. tagdate .. "}"
	      )
  end
 return content
end