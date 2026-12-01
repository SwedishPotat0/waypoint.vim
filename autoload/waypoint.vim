function waypoint#open(name) abort
	let l:path = system('waypoint getPath ' . shellescape(a:name))
	let l:path = trim(l:path)

	if empty(l:path)
		echoerr 'No waypoint found'
		return
	endif

	execute 'edit ' . fnameescape(l:path)
endfunction

function waypoint#add(name, ...) abort
	let l:path = a:0 > 0 ? a:1 : expand('%:p') 
	call system('waypoint add ' . shellescape(a:name) . ' ' . shellescape(l:path))
	echo 'Waypoint ' . a:name . ' added'
endfunction

function waypoint#tag(name, tag) abort
	call system('waypoint tag ' . shellescape(a:name) . ' ' . shellescape(a:tag))
	echo 'Waypoint ' . a:name . ' taged whit: ' . a:tag
endfunction

function waypoint#list(filter, ...) abort
	let l:serch = a:0 > 0 ? a:1 : 'false'
	let l:out = system('waypoint list ' . shellescape(a:filter) . ' ' . shellescape(l:serch) . ' false')
	echo l:out
endfunction

function waypoint#jump(name) abort
	let l:path = system('waypoint getLinked ' . shellescape(a:name))

	if empty(l:path)
		echoerr 'No link found'
		return
	endif

	execute 'cd ' . fnameescape(l:path)
	echo 'Jumped to ' . a:name
endfunction
