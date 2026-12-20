# Function that recurses through a list of files in a given folder
on recurseFolder(targetFolder)
	tell application "Finder"
		set myFiles to every document file of targetFolder
	end tell
	
	# TODO: figure out how to recurse over all folders, not just the initial folder
	repeat with myFile in myFiles
		
		# This has to be up here so that the `open` and `front document` commands always refer to pages documents. Otherwise, the script editor can be the default and write the name of this script file 
		tell application "Pages Creator Studio"
			
			open myFile
			delay 5
			set documentName to the name of the front document
			set documentName to text 1 thru -7 of documentName
			log documentName
			# TODO: figure out how to add folder name / structure to this naming schema
			set exportDestination to (POSIX file "/Users/isaachamm/documents/Pages/MsDoc/" as string) & documentName & ".docx"
			export front document to file exportDestination as Microsoft Word
			
			-- The only way around this delay is a loop that checks if the exported (desired) file now exists. For now, the delay is simpler and probably sufficient
			delay 5
			close front document saving no
		end tell
		
	end repeat
end recurseFolder

tell application "Finder"
	set startFolder to folder POSIX file "/Users/isaachamm/Documents/Pages/Documents"
end tell

recurseFolder(startFolder)

log "ENDING SCRIPT"