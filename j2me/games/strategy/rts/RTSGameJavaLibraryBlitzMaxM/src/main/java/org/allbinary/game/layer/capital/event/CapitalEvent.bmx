' Generated Code Do Not Modify
' package org.allbinary.game.layer.capital.event
' juses AllBinaryEventObject StringMaker

Type CapitalEvent Extends AllBinaryEventObject
    Field value_CapitalEvent:Int
    

    Method jinit_CapitalEvent:CapitalEvent(anyType:Object)
        Self.jinit_AllBinaryEventObject(anyType)
        Return Self
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("CapitalEvent: Value: ~n")
        stringBuffer.appendint(Self.getValue())
        Return stringBuffer.toString()
    End Method
    

    Method getValue:Int()
        Return Self.value_CapitalEvent
    End Method
    

    Method setValue(value:Int)
        Self.value_CapitalEvent = value
    End Method
End Type

Type CapitalEvent_S
    Global jinst:CapitalEvent_S

    Function jc:CapitalEvent_S()
        If jinst = Null Then
            jinst = New CapitalEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

