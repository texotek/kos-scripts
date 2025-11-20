function getSensorList {
    local SensorList to list().
    local plist to ship:parts.

    for item in plist {
        if item:hasmodule("ModuleScienceExperiment") {
            SensorList:add(item).
        }
    }

    return SensorList.
}
function doAllScienceExperiments {
    declare parameter sensorList is list().
    declare parameter verbose is true.

    if sensorList:length = 0 {
        set sensorList to getSensorList().
    }

    if verbose print "Running all Science Experiments".
    for science_sensor in sensorList {
        if not science_sensor:getmodule("ModuleScienceExperiment"):hasdata {
            if Verbose {print "     Running experiment on " + science_sensor:NAME.}
            science_sensor:getmodule("ModuleScienceExperiment"):Deploy.
        }
    }
}