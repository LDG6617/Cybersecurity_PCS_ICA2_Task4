#!/bin/bash
#Luke Gawthorpe G6043212
#Script to backup a non-empty directory to an archive file

#check if not one comand line argument 
if [ $# -ne 1 ]; then 
	#warn and exit
	echo -e "/nIntput Error: Please provide only one directory path"
	exit 1
	
fi

#save argument 
directory_path="$1"

#check if path is not directory
if [ ! -d "$directory_path" ]; then
	#warn and exit
	echo -e "\nInput Error:"
	
fi

#check if directory is empty
if [ "$(ls -A "$directory_path" | wc -l )" -eq 0 ]; then
	#warn and exit
	echo -e "\nProcessing Error: '$directory_path' is an empty directory.\n"
	exit 1
		
	
fi
#get name of directory to be archived
directory_name=$ (basename "$directory_path")
#get parent of directory
parent_directory=$(diename "$directory_path")
#get current date 
current_date=$(date +%Y-%m-%d)

