# Syntax inside syntax: markdown hands each fenced block to the rules of its
# language, and those hand on what they embed: awk, Python and SQL inside a
# shell script, CSS and JavaScript inside HTML, a Jinja2 template, C, JSON,
# a mermaid diagram and a diff.
Source ../settings.tape

Hide
Type "bluerig NESTED.md" Enter
Sleep 1.5s
Show

Sleep 4.5s
PageDown
Sleep 4.5s
PageDown
Sleep 4.5s
PageDown
Sleep 4.5s
