run lib_science.ks.

function getSteeringAngle {
    local ship_altitude to ship:altitude.

    if ship_altitude > 10_000 return heading(0, 80).
    else if ship_altitude > 20_000 return heading(0, 75).
    else if ship_altitude > 30_000 return heading(0, 70).
    else if ship_altitude > 40_000 return heading(0, 65).
    else if ship_altitude > 50_000 return heading(0, 60).
    else return heading(90,90).
}


function main {
    LOCK STEERING TO getSteeringAngle().
    LOCK THROTTLE TO 1.

    PRINT "STARTING ROCKET".
    STAGE.
    WHEN availableThrust = 0 or 
        (stage:resourceslex["Liquidfuel"]:amount = 0 and stage:resourceslex["SolidFuel"]:amount = 0) then
    {
        PRINT "STAGING".
        Stage.
        preserve.
    }

    PRINT "Waiting until ship altitude is above 70_000".
    WAIT UNTIL ship:altitude > 70_000.
    PRINT "DOING THE SCIENCE EXPERIMENTS".
    doAllScienceExperiments().
    stage.
    WAIT UNTIL ship:altitude < 20000.
    stage.
}

main().