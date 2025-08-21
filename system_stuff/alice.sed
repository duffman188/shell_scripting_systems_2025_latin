
/[[:alnum:]_]*[Mm][Oo][Uu][Ss][Ee].*[[:alnum:]_]*[Mm][Oo][Uu][Ss][Ee]/I {
  s/([[:alnum:]_]*[Mm][Oo][Uu][Ss][Ee]).*([[:alnum:]_]*[Mm][Oo][Uu][Ss][Ee])/\1lamb\2/I
  p
  d
}

