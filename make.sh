# Writes the small pages that send old github.io links to the new address. Run: bash forward/make.sh
cd "$(dirname "$0")"
for page in "" dashboard/ barber/ terms/ privacy/ 404; do
  if [ "$page" = 404 ]; then file=404.html; url=https://wifrea.celestial.qzz.io/; else mkdir -p "./$page"; file="./${page}index.html"; url="https://wifrea.celestial.qzz.io/$page"; fi
  printf '<!doctype html>\n<meta charset="utf-8">\n<meta http-equiv="refresh" content="0; url=%s">\n<meta name="viewport" content="width=device-width, initial-scale=1">\n<title>Wifrea has moved</title>\n<p>This page has moved to <a href="%s">%s</a>.</p>\n' "$url" "$url" "$url" > "$file"
done
