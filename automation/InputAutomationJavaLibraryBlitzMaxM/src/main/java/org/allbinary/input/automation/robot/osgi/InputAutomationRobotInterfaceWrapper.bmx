' Generated Code Do Not Modify
' package org.allbinary.input.automation.robot.osgi
' juses InputRobotInterface

Type InputAutomationRobotInterfaceWrapper Extends JObject
    Field inputRobotInterface_InputAutomationRobotInterfaceWrapper_t:InputRobotInterface
    

    Method jinit_InputAutomationRobotInterfaceWrapper:InputAutomationRobotInterfaceWrapper(inputRobotInterface_l:InputRobotInterface)
        Self.setInputRobotInterface(inputRobotInterface_l)
        Return Self
    End Method
    

    Method getInputRobotInterface:InputRobotInterface()
        Return Self.inputRobotInterface_InputAutomationRobotInterfaceWrapper_t
    End Method
    

    Method setInputRobotInterface(inputRobotInterface_l:InputRobotInterface)
        Self.inputRobotInterface_InputAutomationRobotInterfaceWrapper_t = inputRobotInterface_l
    End Method
End Type

Type InputAutomationRobotInterfaceWrapper_S
    Global jinst:InputAutomationRobotInterfaceWrapper_S

    Function jc:InputAutomationRobotInterfaceWrapper_S()
        If jinst = Null Then
            jinst = New InputAutomationRobotInterfaceWrapper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

