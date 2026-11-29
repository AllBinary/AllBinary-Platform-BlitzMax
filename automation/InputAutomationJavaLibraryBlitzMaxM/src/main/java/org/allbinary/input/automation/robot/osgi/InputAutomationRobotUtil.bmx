' Generated Code Do Not Modify
' package org.allbinary.input.automation.robot.osgi
' juses InputAutomationRobotInterfaceWrapper InputAutomationRobotChangeEvent InputRobotInterface Exception

Type InputAutomationRobotUtil Extends JObject
    

    Method jinit_InputAutomationRobotUtil:InputAutomationRobotUtil()
        Return Self
    End Method
End Type

Type InputAutomationRobotUtil_S
    Global jinst:InputAutomationRobotUtil_S

    Function jc:InputAutomationRobotUtil_S()
        If jinst = Null Then
            jinst = New InputAutomationRobotUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getChangeEvent:InputAutomationRobotChangeEvent(inputRobotInterface_l:InputRobotInterface)
        Local inputAutomationRobotInterfaceWrapper_l:InputAutomationRobotInterfaceWrapper = New InputAutomationRobotInterfaceWrapper.jinit_InputAutomationRobotInterfaceWrapper(inputRobotInterface_l)
        Local inputAutomationRobotChangeEvent_l:InputAutomationRobotChangeEvent = New InputAutomationRobotChangeEvent.jinit_InputAutomationRobotChangeEvent(inputAutomationRobotInterfaceWrapper_l)
        Return inputAutomationRobotChangeEvent_l
    End Function
End Type

