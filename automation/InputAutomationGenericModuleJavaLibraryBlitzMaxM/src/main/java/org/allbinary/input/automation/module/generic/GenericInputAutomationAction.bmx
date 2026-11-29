' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic
' juses InputAutomationActionInterface Exception InputRobotInterface

Type GenericInputAutomationAction Extends JObject Implements InputAutomationActionInterface
    

    Method jinit_GenericInputAutomationAction:GenericInputAutomationAction()
        Return Self
    End Method
    

    Method test()
    End Method
    

    Method getInputRobotInterfaceArray:InputRobotInterface[]()
        Return Null
    End Method
End Type

Type GenericInputAutomationAction_S
    Global jinst:GenericInputAutomationAction_S

    Function jc:GenericInputAutomationAction_S()
        If jinst = Null Then
            jinst = New GenericInputAutomationAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

