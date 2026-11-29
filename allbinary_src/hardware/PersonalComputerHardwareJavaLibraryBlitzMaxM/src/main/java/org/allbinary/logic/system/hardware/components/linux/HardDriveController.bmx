' Generated Code Do Not Modify
' package org.allbinary.logic.system.hardware.components.linux
' juses HardwareComponentInterface HardDriveControllerInterface

Type HardDriveController Extends JObject Implements HardwareComponentInterface, HardDriveControllerInterface
    Field data_HardDriveController:String
    

    Method jinit_HardDriveController:HardDriveController(data:String)
        Self.data_HardDriveController = data
        Return Self
    End Method
    

    Method compareTo:Int(componentInterface:HardwareComponentInterface)
        Return True
    End Method
    

    Method toString:String()
        Return Self.data_HardDriveController
    End Method
End Type

Type HardDriveController_S
    Global jinst:HardDriveController_S

    Function jc:HardDriveController_S()
        If jinst = Null Then
            jinst = New HardDriveController_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

