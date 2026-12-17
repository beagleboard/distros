# sboms-nest.awk — nest spdx-json/cyclonedx-json under "sboms:"
{
  if (match($0, /^[ \t]*/) && (rest = substr($0, RLENGTH + 1)) ~ /^(spdx-json|cyclonedx-json):/) {
    ind = substr($0, 1, RLENGTH)
    if (prev_sboms_ind != "" && length(ind) > length(prev_sboms_ind)) { print; next }  # already nested
    if (!inblock || ind != blockind) { print ind "sboms:"; inblock = 1; blockind = ind }
    print ind "  " rest
    next
  }
  inblock = 0
  if (match($0, /^[ \t]*sboms:[ \t]*$/)) prev_sboms_ind = substr($0, 1, RLENGTH - length("sboms:"))
  else if ($0 !~ /^[ \t]*$/) prev_sboms_ind = ""
  print
}
