' Generated Code Do Not Modify
' package org.allbinary.game.input.analog
' juses CustomGPoint

Type AnalogLocationInput Extends JObject
    Field playerId_AnalogLocationInput:Int
    Field customGPoint_AnalogLocationInput_t:CustomGPoint
    Field rz_AnalogLocationInput:Int
    Field rightTrigger_AnalogLocationInput:Int
    Field leftTrigger_AnalogLocationInput:Int
    

    Method jinit_AnalogLocationInput:AnalogLocationInput(playerId:Int)
        Self.playerId_AnalogLocationInput = playerId
        Self.customGPoint_AnalogLocationInput_t = New CustomGPoint.jinit_CustomGPoint(0, 0, 0)
        Return Self
    End Method
    

    Method getPlayerId:Int()
        Return Self.playerId_AnalogLocationInput
    End Method
    

    Method getCustomGPoint:CustomGPoint()
        Return Self.customGPoint_AnalogLocationInput_t
    End Method
    

    Method getRz:Int()
        Return Self.rz_AnalogLocationInput
    End Method
    

    Method setRz(rz:Int)
        Self.rz_AnalogLocationInput = rz
    End Method
    

    Method getRightTrigger:Int()
        Return Self.rightTrigger_AnalogLocationInput
    End Method
    

    Method setRightTrigger(rightTrigger:Int)
        Self.rightTrigger_AnalogLocationInput = rightTrigger
    End Method
    

    Method getLeftTrigger:Int()
        Return Self.leftTrigger_AnalogLocationInput
    End Method
    

    Method setLeftTrigger(leftTrigger:Int)
        Self.leftTrigger_AnalogLocationInput = leftTrigger
    End Method
End Type

Type AnalogLocationInput_S
    Global jinst:AnalogLocationInput_S
    Field NULL_ANALOG_LOCATION_INPUT:AnalogLocationInput

    Function jc:AnalogLocationInput_S()
        If jinst = Null Then
            jinst = New AnalogLocationInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_ANALOG_LOCATION_INPUT = New AnalogLocationInput.jinit_AnalogLocationInput(-1)
    End Method
End Type

