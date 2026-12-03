#!/usr/bin/env bash
export LC_ALL="C"
export TW_THEME="portrait_hdpi"
export TARGET_SCREEN_WIDTH="1200"
export TARGET_SCREEN_HEIGHT="1920"

cd bootable/recovery

for p in ../../device/infinix/Infinix-XPAD/patches/*; do
    [ -e "$p" ] || continue
    if ! git am -3 < "$p"; then
        git am --abort 2>/dev/null || true
        if patch -p1 -R --dry-run < "$p" >/dev/null 2>&1; then
            echo "Skipping $p (already applied in OrangeFox)"
        else
            patch -p1 < "$p" || {
                echo "Failed to apply $p"
                exit 1
            }
        fi
    fi
done

cd ../../
