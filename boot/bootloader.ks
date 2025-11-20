wait until ship:unpacked.
clearScreen.

function loadScript {
    declare parameter file.
    declare parameter verbose is true.

    local filepath is "0:/" + file.
    if not exists(filepath) {
        if verbose
            print "Script " + filepath + " does not exist".
    }

    local destinationpath is "1:/" + file.
    copyPath(filepath, destinationpath).
    if verbose print "Moved script " + file + "to 1".
}

loadScript("0:/lib_science.ks", "1:/").
loadScript("0:/flight.ks", "1:/").
switch to 1.
RUNPATH("flight.ks").