#!/bin/bash
cd a1_materials/chapters ||exit 1
grep -c Alice chapter[0-9][0-9].txt > alice_counts.txt 
wc -l chapter[0-9][0-9].txt | head -n -1  > chapter_counts.txt
paste alice_counts.txt chapter_counts.txt
rm alice_counts.txt chapter_counts.txt

