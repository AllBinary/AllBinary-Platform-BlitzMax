' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.linux
' juses HardwareComponentInterface

Type Unknown Extends JObject Implements HardwareComponentInterface
    Field data_Unknown:String
    

    Method jinit_Unknown:Unknown(data:String)
        Self.data_Unknown = data
        Return Self
    End Method
    

    Method compareTo:Int(componentInterface:HardwareComponentInterface)
        Return True
    End Method
    

    Method toString:String()
        Return Self.data_Unknown
    End Method
End Type

Type Unknown_S
    Global jinst:Unknown_S

    Function jc:Unknown_S()
        If jinst = Null Then
            jinst = New Unknown_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

