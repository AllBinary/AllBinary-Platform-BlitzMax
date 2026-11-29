' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.android
' juses HardwareComponentInterface

Type UnknownHardware Extends JObject Implements HardwareComponentInterface
    Field data_UnknownHardware:String
    

    Method jinit_UnknownHardware:UnknownHardware(data:String)
        Self.data_UnknownHardware = data
        Return Self
    End Method
    

    Method compareTo:Int(componentInterface:HardwareComponentInterface)
        Return True
    End Method
    

    Method toString:String()
        Return Self.data_UnknownHardware
    End Method
End Type

Type UnknownHardware_S
    Global jinst:UnknownHardware_S

    Function jc:UnknownHardware_S()
        If jinst = Null Then
            jinst = New UnknownHardware_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

