#!/bin/bash

cd 

if [ -d "Descargas" ];then

	cd "Descargas"
else 
	cd "Downloads"
fi


if [ ! -d "pictures" ]; then
	
	mkdir pictures		
fi


if [ ! -d "videos" ]; then
	
	mkdir videos		
fi

if [ ! -d "documents" ]; then
	mkdir documents
fi


if [ ! -d "folders" ] ; then 
	mkdir folders
fi 

if [ ! -d "compressed" ]; then
	mkdir compressed
fi

if [ ! -d "installers" ]; then

	mkdir installers
fi

if [ ! -d "programming_files" ]; then
	mkdir programming_files 
fi

if [ ! -d "databases" ]; then
	mkdir databases
fi


if [ ! -d "diagrams" ]; then
	mkdir diagrams
fi
for i in *;do
	
	ext="${i##*.}"
	
	if [[ -d "$i" && "$i" != "compressed" && "$i" != "installers" && "$i" != "pictures" && "$i" != "folders" && "$i" != "videos" && "$i" != "documents" && "$i" != "programming_files" && "$i" != "databases" && "$i" != "diagrams" ]]; then
		sudo mv "$i" folders/
	fi
	
	if [[ "$ext" == "png" || "$ext" == "jpg" || "$ext" == "jpeg" ]]; then
	
		sudo mv "$i" pictures/

	elif [[ "$ext" == "gif" || "$ext" == "mp4" || "$ext" == "mkv" || "$ext" == "webm" || "$ext" == ".mov" ]]; then
			
		sudo mv "$i" videos/
	
	elif [[ "$ext" == "docx" || "$ext" == "pdf" || "$ext" == "xlsx" || "$ext" == "doc" || "$ext" == "txt" ]]; then

		sudo mv "$i" documents
	
	elif [[ "$ext" == "zip" || "$ext" == "7z" || "$ext" == "rar" || "$ext" == "tar" || "$ext" == "gz" || "$ext" == "xz"  || "$ext" == "iso" ]]; then
		sudo mv "$i" compressed
	
	elif [[ "$ext" == "deb" || "$ext" == "Appimage" ]]; then
		sudo mv "$i" installers
	
	elif [[ "$ext" == "py" || "$ext" == "java" || "$ext" == "lua" || "$ext" == "rs" || "$ext" == "js" || "$ext" == "html" || "$ext" == "sh" ]]; then
		sudo mv "$i" programming_files

	elif [[ "$ext" == "json" || "$ext" == "sql" ]]; then
		sudo mv "$i" databases
	
	elif [[ "$ext" == "drawio" || "$ext" == "dio" || "$ext" == "dot" || "$ext" == "svg" ]]; then
		sudo mv "$i" diagrams


	fi

done

declare -A options

options["-d"]="sudo rm -rf"
options["-w"]="du -sh "
flag=false
last_command=" "


for option in "$@";do 
	
	if [[ $flag == true ]];then
		last_command+=" $option"
		echo "$last_command"
		$last_command
		flag=false

	fi 

	if [[ "$option" == "-d" ]]; then
		last_command+="${options[$option]}"
		flag=true
	
	elif [[ "$option" == "-a" ]];then

		sudo rm -rf *
	
	elif [[ "$option" == "-w" ]];then

		for  i in *;do
			if [[ -d "$i" ]];then
				du -sh "$i"
			fi

		done
	
	elif [[ "$option" == "-h" ]]; then
		
		echo "CLEANER OPTIONS:"
		echo "-h show options"
		echo "-a delete all the files from Downloads"
		echo "-w show the weight of each folder"
		echo "-d [folder_name] delete a specific folder"
		echo " "
		echo "the program always will organize all the files in 9 folders:"
		echo "-videos"
		echo "-pictures"
		echo "-installers"
		echo "-folders"
		echo "-documents"
		echo "-programming_files"
		echo "-diagrams"
		echo "-databases"
		echo "-compressed"
	fi	
	
done

