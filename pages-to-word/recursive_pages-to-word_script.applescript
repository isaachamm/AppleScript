# Reference for this: https://stackoverflow.com/questions/43691167/how-to-find-a-folder-using-applescript
set pagesFolder to "<origin-folder-path>"

tell application "Pages Creator Studio"

	delay 20


	tell application "Finder"
		set myFiles to every document file of folder POSIX file "<origin-folder-path>"
	end tell
	
	# TODO: figure out how to recurse over all folders, not just the initial folder
	repeat with myFile in myFiles
		
		open myFile
		delay 0.25
		set documentName to the name of the front document
		set documentName to text 1 thru -7 of documentName
		log documentName
		# TODO: figure out how to add folder name / structure to this naming schema
		set exportDestination to (POSIX file "<desired-dest-folder-path>" as string) & documentName & ".docx"
		export front document to file exportDestination as Microsoft Word
		# TODO: figure out if there's a way around this delay
		delay 20
		# close
		
	end repeat
end tell