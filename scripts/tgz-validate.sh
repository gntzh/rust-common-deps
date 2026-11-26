	find vendor.js -type f -name '*.tgz' -print0 | \
	xargs -0 -r -P 8 -I '{}' sh -c '
		if ! gzip -t "$1" 2>/dev/null; then
			echo "BROKEN, removing: $1"
			rm -f -- "$1"
		fi
	' _ '{}'
