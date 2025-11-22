paths=$(find . -maxdepth 1 -type d -not -path '*/[@.]*')
flavors=("latte" "frappe" "macchiato" "mocha")
for path in $paths; do
	path=${path#"./"}
	if [ "$path" = "." ]; then
		continue
	fi
	filepaths=("${flavors[@]/#/export/$path-}")
	filepaths=("${filepaths[@]/%/-1080p.png}")
	catwalk -C $path -o "preview.png" ${filepaths[*]}
	echo "${path^} preview built." 
done

