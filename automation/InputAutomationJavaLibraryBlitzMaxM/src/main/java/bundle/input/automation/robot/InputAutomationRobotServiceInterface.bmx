' Generated Code Do Not Modify
' package bundle.input.automation.robot
' juses OSGIServiceInterface InputRobotInterface

Interface InputAutomationRobotServiceInterface Extends OSGIServiceInterface
    Method getInputRobotInterfaceArray:InputRobotInterface[]()
End Interface

Type InputAutomationRobotServiceInterface_S
    Global jinst:InputAutomationRobotServiceInterface_S

    Function jc:InputAutomationRobotServiceInterface_S()
        If jinst = Null Then
            jinst = New InputAutomationRobotServiceInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

