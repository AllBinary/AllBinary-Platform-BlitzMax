' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.linux
' juses HardwareComponentInterface MachineAccessControlAddressInterface StringUtil

Type MachineAccessControlAddress Extends JObject Implements HardwareComponentInterface, MachineAccessControlAddressInterface
    

    Method jinit_MachineAccessControlAddress:MachineAccessControlAddress()
        Return Self
    End Method
    

    Method compareTo:Int(componentInterface:HardwareComponentInterface)
        Return True
    End Method
    

    Method toString:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
End Type

Type MachineAccessControlAddress_S
    Global jinst:MachineAccessControlAddress_S

    Function jc:MachineAccessControlAddress_S()
        If jinst = Null Then
            jinst = New MachineAccessControlAddress_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

