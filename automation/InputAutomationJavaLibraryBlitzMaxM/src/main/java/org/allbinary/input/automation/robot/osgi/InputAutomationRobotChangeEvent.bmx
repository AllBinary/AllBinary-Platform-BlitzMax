' Generated Code Do Not Modify
' package org.allbinary.input.automation.robot.osgi
' juses InputAutomationRobotInterfaceWrapper

Type InputAutomationRobotChangeEvent Extends JObject
    Field inputAutomationRobotInterfaceWrapper_InputAutomationRobotChangeEvent_t:InputAutomationRobotInterfaceWrapper
    

    Method jinit_InputAutomationRobotChangeEvent:InputAutomationRobotChangeEvent(inputAutomationRobotInterfaceWrapper_l:InputAutomationRobotInterfaceWrapper)
        Self.setInputAutomationRobotInterfaceWrapper(inputAutomationRobotInterfaceWrapper_l)
        Return Self
    End Method
    

    Method getInputAutomationRobotInterfaceWrapper:InputAutomationRobotInterfaceWrapper()
        Return Self.inputAutomationRobotInterfaceWrapper_InputAutomationRobotChangeEvent_t
    End Method
    

    Method setInputAutomationRobotInterfaceWrapper(inputAutomationRobotInterfaceWrapper_l:InputAutomationRobotInterfaceWrapper)
        Self.inputAutomationRobotInterfaceWrapper_InputAutomationRobotChangeEvent_t = inputAutomationRobotInterfaceWrapper_l
    End Method
End Type

Type InputAutomationRobotChangeEvent_S
    Global jinst:InputAutomationRobotChangeEvent_S

    Function jc:InputAutomationRobotChangeEvent_S()
        If jinst = Null Then
            jinst = New InputAutomationRobotChangeEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

