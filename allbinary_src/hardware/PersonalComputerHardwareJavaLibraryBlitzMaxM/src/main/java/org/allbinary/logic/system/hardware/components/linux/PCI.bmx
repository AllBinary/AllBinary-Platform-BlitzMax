' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.linux
' juses HardwareComponentInterface VideoInterface

Type PCI Extends JObject Implements HardwareComponentInterface, VideoInterface
    Field data_PCI:String
    

    Method jinit_PCI:PCI(data:String)
        Self.data_PCI = data
        Return Self
    End Method
    

    Method compareTo:Int(componentInterface:HardwareComponentInterface)
        Return True
    End Method
    

    Method toString:String()
        Return Self.data_PCI
    End Method
End Type

Type PCI_S
    Global jinst:PCI_S

    Function jc:PCI_S()
        If jinst = Null Then
            jinst = New PCI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

