# Syntax highlighting: HTML with its style sheet and script, a Smarty
# template laid over HTML, markdown with its blocks of code, and a shell
# script with what stands in its ${...}.
Source ../settings.tape

Hide
Type "coole page.html" Enter
Sleep 1.5s
Show
Sleep 4s

Hide
Escape
Type "0"
Sleep 500ms
Type "clear; coole report.tpl" Enter
Sleep 1.5s
Show
Sleep 4s

Hide
Escape
Type "0"
Sleep 500ms
Type "clear; coole README.md" Enter
Sleep 1.5s
Show
Sleep 4s

Hide
Escape
Type "0"
Sleep 500ms
Type "clear; coole deploy.sh" Enter
Sleep 1.5s
Show
Sleep 4s
