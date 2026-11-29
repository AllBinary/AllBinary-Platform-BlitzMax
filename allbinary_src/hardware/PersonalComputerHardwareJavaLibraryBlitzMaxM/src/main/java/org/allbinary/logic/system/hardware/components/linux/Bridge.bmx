' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.linux
' juses HardwareComponentInterface BridgeInterface

Type Bridge Extends JObject Implements HardwareComponentInterface, BridgeInterface
    Field data_Bridge:String
    

    Method jinit_Bridge:Bridge(data:String)
        Self.data_Bridge = data
        Return Self
    End Method
    

    Method compareTo:Int(componentInterface:HardwareComponentInterface)
        Return True
    End Method
    

    Method toString:String()
        Return Self.data_Bridge
    End Method
End Type

Type Bridge_S
    Global jinst:Bridge_S

    Function jc:Bridge_S()
        If jinst = Null Then
            jinst = New Bridge_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

