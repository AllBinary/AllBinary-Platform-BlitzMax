' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.linux
' juses HardwareComponentInterface EthernetInterface

Type Ethernet Extends JObject Implements HardwareComponentInterface, EthernetInterface
    Field data_Ethernet:String
    

    Method jinit_Ethernet:Ethernet(data:String)
        Self.data_Ethernet = data
        Return Self
    End Method
    

    Method compareTo:Int(componentInterface:HardwareComponentInterface)
        Return True
    End Method
    

    Method toString:String()
        Return Self.data_Ethernet
    End Method
End Type

Type Ethernet_S
    Global jinst:Ethernet_S

    Function jc:Ethernet_S()
        If jinst = Null Then
            jinst = New Ethernet_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

