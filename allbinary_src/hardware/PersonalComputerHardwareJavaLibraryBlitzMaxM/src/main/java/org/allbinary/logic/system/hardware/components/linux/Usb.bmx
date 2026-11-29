' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.linux
' juses HardwareComponentInterface UsbInterface

Type Usb Extends JObject Implements HardwareComponentInterface, UsbInterface
    Field data_Usb:String
    

    Method jinit_Usb:Usb(data:String)
        Self.data_Usb = data
        Return Self
    End Method
    

    Method compareTo:Int(componentInterface:HardwareComponentInterface)
        Return True
    End Method
    

    Method toString:String()
        Return Self.data_Usb
    End Method
End Type

Type Usb_S
    Global jinst:Usb_S

    Function jc:Usb_S()
        If jinst = Null Then
            jinst = New Usb_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

