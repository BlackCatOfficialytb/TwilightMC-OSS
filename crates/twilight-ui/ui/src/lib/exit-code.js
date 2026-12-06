// Exit codes are technical identifiers, not quantities: Fluent formats numeric
// arguments with Intl.NumberFormat, which turns -1073741510 into
// "-1,073,741,510". Passing strings keeps the code verbatim, and the hex form
// uses the absolute 32-bit value (0x3FFFFEC6) like the Windows status docs.

/** Fluent arguments for the standard launcher exit line. */
export function formatExitCodeArgs(code) {
  const value = Number(code);
  const finite = Number.isFinite(value) ? value : 0;
  return {
    code: String(finite),
    hex: Math.abs(finite).toString(16).toUpperCase(),
  };
}

/** Renders the localized "process terminated" line for a raw exit code. */
export function formatExitCodeLine(t, code) {
  return t('console-exit-code', formatExitCodeArgs(code));
}
