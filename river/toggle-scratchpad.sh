#!/bin/bash
scratch_tag=$((1 << 31))
riverctl toggle-focused-tags ${scratch_tag}
riverctl focus-view
