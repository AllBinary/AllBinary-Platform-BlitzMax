' Generated Code Do Not Modify
' package bundle.input.automation.robot
' juses InputAutomationRobotChangeEvent

Interface InputAutomationRobotChangeListener
    Method onAdd(inputAutomationRobotChangeEvent_l:InputAutomationRobotChangeEvent)
    Method onRemove(inputAutomationRobotChangeEvent_l:InputAutomationRobotChangeEvent)
End Interface

Type InputAutomationRobotChangeListener_S
    Global jinst:InputAutomationRobotChangeListener_S

    Function jc:InputAutomationRobotChangeListener_S()
        If jinst = Null Then
            jinst = New InputAutomationRobotChangeListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

