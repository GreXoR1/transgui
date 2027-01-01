# MetaDarkStyle (vendored)

Dark theme support for the Windows LCL widgetset.

- Source: https://github.com/zamtmn/metadarkstyle
- Commit: f85a9b897f745ee5bc5bc937aacf688e9264cbc4
- License: GNU LGPL 2.1 or later with a linking exception; `udarkstyle.pas` is MIT. See the unit headers.

Only the runtime units are included. Local change: a pointer cast in
`TaskDialogIndirectDark`, needed to compile with Lazarus 2.2.6.
