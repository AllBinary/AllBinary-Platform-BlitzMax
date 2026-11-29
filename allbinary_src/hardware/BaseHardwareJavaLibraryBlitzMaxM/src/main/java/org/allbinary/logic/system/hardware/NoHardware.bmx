' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware
' juses HardwareInterface NoHardwareComponent HardwareComponentInterface StdUtil ABHashtable

Type NoHardware Extends JObject Implements HardwareInterface

    Method jinit_NoHardware:NoHardware()
        Return Self
    End Method
    

    Method getComponent:HardwareComponentInterface(index:Int)
        Return NoHardwareComponent_S.getInstance()
    End Method
    

    Method toString:String()
        Return "No Hardware"
    End Method
    

    Method compareTo:Int(hardwareInterface_l:HardwareInterface)
        Return True
    End Method
    

    Method difference:ABHashtable(hardwareInterface_l:HardwareInterface)
        Return StdUtil_S.getInstance().NULL_TABLE
    End Method
End Type

Type NoHardware_S
    Global jinst:NoHardware_S
    Field instance:HardwareInterface

    Function jc:NoHardware_S()
        If jinst = Null Then
            jinst = New NoHardware_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NoHardware.jinit_NoHardware()
    End Method
    

    Function getInstance:HardwareInterface()
        Return NoHardware_S.jc().instance
    End Function
End Type

