' Generated Code Do Not Modify
' package org.allbinary.input.automation.robot
' juses

Type TempInputRobotNames Extends JObject
    

    Method jinit_TempInputRobotNames:TempInputRobotNames()
        Return Self
    End Method
End Type

Type TempInputRobotNames_S
    Global jinst:TempInputRobotNames_S
    Field LOW_NAME:String
    Field SYS_NAME:String
    Field DX_NAME:String

    Function jc:TempInputRobotNames_S()
        If jinst = Null Then
            jinst = New TempInputRobotNames_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.LOW_NAME = "Low Level"
        Self.SYS_NAME = "System Drivers"
        Self.DX_NAME = "DirectX"
    End Method
End Type

