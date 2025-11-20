@lazyGlobal off.

clearScreen.

function main {
	print ship:parts[0].
	print ship:obt:body:altitude:typename.
}

declare function deg_to_rad {
    declare parameter deg.

    return constant:PI * deg / 180.
}
declare function ListScienceModules {
	local scienceModules to list().
	local partList to ship:parts.

	for thePart in partList {
		local moduleList to thePart:modules.
		from {local i is 0.} until i = moduleList:length step {set i to i+1.} do {
			local theModule to moduleList[i].
			// just check for the Module Name. This might be extended in the future.
			if (theModule = "ModuleScienceExperiment") or (theModule = "DMModuleScienceAnimate") {
				scienceModules:add(thePart:getModuleByIndex(i)). // add it to the list
			}
		}
	}
	return scienceModules.
}

main.