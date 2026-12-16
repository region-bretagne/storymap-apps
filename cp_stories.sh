src="/var/www/georchestra/htdocs/storymap-apps"
dst="/var/www/georchestra/htdocs/storymap/stories"

sudo mkdir -p "$dst"

sudo find "$src" -mindepth 1 -maxdepth 1 -type d -print0 |
while IFS= read -r -d '' dir; do
    sudo ln -s "$dir" "$dst/$(basename "$dir")"
done
