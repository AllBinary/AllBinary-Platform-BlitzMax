' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware
' juses HardwareComponentInterface ABHashtable

Interface HardwareInterface
    Method getComponent:HardwareComponentInterface(index:Int)
    Method compareTo:Int(hardwareInterface_l:HardwareInterface)
    Method difference:ABHashtable(hardwareInterface_l:HardwareInterface)
End Interface

Type HardwareInterface_S
    Global jinst:HardwareInterface_S

    Function jc:HardwareInterface_S()
        If jinst = Null Then
            jinst = New HardwareInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

