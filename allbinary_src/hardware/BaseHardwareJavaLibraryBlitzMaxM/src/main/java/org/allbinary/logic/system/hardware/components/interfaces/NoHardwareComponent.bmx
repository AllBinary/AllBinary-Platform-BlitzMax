' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.interfaces
' juses HardwareComponentInterface StringUtil

Type NoHardwareComponent Extends JObject Implements HardwareComponentInterface

    Method jinit_NoHardwareComponent:NoHardwareComponent()
        Return Self
    End Method
    

    Method compareTo:Int(componentInterface:HardwareComponentInterface)
        If Object(Self) = Object(componentInterface) Then
            Return True
        End If
        Return False
    End Method
    

    Method toString:String()
        Return StringUtil_S.getInstance().NULL_STRING
    End Method
End Type

Type NoHardwareComponent_S
    Global jinst:NoHardwareComponent_S
    Field instance:NoHardwareComponent

    Function jc:NoHardwareComponent_S()
        If jinst = Null Then
            jinst = New NoHardwareComponent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NoHardwareComponent.jinit_NoHardwareComponent()
    End Method
    

    Function getInstance:NoHardwareComponent()
        Return NoHardwareComponent_S.jc().instance
    End Function
End Type

