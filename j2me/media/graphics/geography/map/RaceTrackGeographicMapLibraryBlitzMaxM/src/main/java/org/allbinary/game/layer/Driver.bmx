' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses SmallIntegerSingletonFactory Aggression JInteger

Type Driver Extends JObject
    Field turnSpeed_Driver:JInteger
    Field trackPathSelectionSkill_Driver:JInteger
    Field aggression_Driver_t:Aggression

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Driver()
        Self.turnSpeed_Driver = SmallIntegerSingletonFactory_S.getInstance().getAt(0)
        Self.trackPathSelectionSkill_Driver = SmallIntegerSingletonFactory_S.getInstance().getAt(0)
    End Method
    

    Method jinit_Driver:Driver(turnSpeed:JInteger, trackPathSelectionSkill:JInteger, aggression_l:Aggression)
        Self.jfields_Driver()
        Self.setTurnSpeed(turnSpeed)
        Self.setTrackPathSelectionSkill(trackPathSelectionSkill)
        Self.aggression_Driver_t = aggression_l
        Return Self
    End Method
    

    Method getTurnSpeed:JInteger()
        Return Self.turnSpeed_Driver
    End Method
    

    Method setTurnSpeed(turnSpeed:JInteger)
        Self.turnSpeed_Driver = turnSpeed
    End Method
    

    Method getTrackPathSelectionSkill:JInteger()
        Return Self.trackPathSelectionSkill_Driver
    End Method
    

    Method setTrackPathSelectionSkill(trackPathSelectionSkill:JInteger)
        Self.trackPathSelectionSkill_Driver = trackPathSelectionSkill
    End Method
    

    Method getAggression:Aggression()
        Return Self.aggression_Driver_t
    End Method
    

    Method setAggression(aggression_l:Aggression)
        Self.aggression_Driver_t = aggression_l
    End Method
End Type

Type Driver_S
    Global jinst:Driver_S
    Field NULL_DRIVER:Driver

    Function jc:Driver_S()
        If jinst = Null Then
            jinst = New Driver_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_DRIVER = New Driver.jinit_Driver(SmallIntegerSingletonFactory_S.getInstance().getAt(0), SmallIntegerSingletonFactory_S.getInstance().getAt(0), New Aggression.jinit_Aggression(SmallIntegerSingletonFactory_S.getInstance().getAt(0), SmallIntegerSingletonFactory_S.getInstance().getAt(0), SmallIntegerSingletonFactory_S.getInstance().getAt(0)))
    End Method
End Type

