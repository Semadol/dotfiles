#!/bin/bash

bspc subscribe node_state | while read -r _ _ _ _ state status; do
	if [ "$state" = "fullscreen" ]; then
		if [ "$status" = "on" ]; then
			polybar-msg cmd hide
		else
			polybar-msg cmd show
		fi
	fi
done
