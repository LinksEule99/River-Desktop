#!/bin/dash
# River layout indicator script for waybar
# Shows []= for tiling, ><> for floating

while true; do
    # Get the list of views and check if the focused one is floating
    focused=$(riverctl list-views | grep focused | grep -o 'floating: [a-z]*' | cut -d' ' -f2)
    
    if [ "$focused" = "true" ]; then
        echo '{"text": "><>", "class": "floating"}'
    else
        echo '{"text": "[]=", "class": "tiling"}'
    fi
    
    sleep 0.5
done
