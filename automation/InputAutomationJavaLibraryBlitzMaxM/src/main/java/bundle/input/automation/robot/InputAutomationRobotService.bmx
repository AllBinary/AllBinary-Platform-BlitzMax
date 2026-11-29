' Generated Code Do Not Modify
' package bundle.input.automation.robot
' juses InputAutomationRobotServiceInterface InputRobotInterface

Type InputAutomationRobotService Extends JObject Implements InputAutomationRobotServiceInterface
    Field inputRobotInterfaceArray_InputAutomationRobotService:InputRobotInterface[]
    

    Method jinit_InputAutomationRobotService:InputAutomationRobotService(inputRobotInterfaceArray:InputRobotInterface[])
        Self.setInputRobotInterfaceArray(inputRobotInterfaceArray)
        Return Self
    End Method
    

    Method getInputRobotInterfaceArray:InputRobotInterface[]()
        Return Self.inputRobotInterfaceArray_InputAutomationRobotService
    End Method
    

    Method setInputRobotInterfaceArray(inputRobotInterfaceArray:InputRobotInterface[])
        Self.inputRobotInterfaceArray_InputAutomationRobotService = inputRobotInterfaceArray
    End Method
End Type

Type InputAutomationRobotService_S
    Global jinst:InputAutomationRobotService_S

    Function jc:InputAutomationRobotService_S()
        If jinst = Null Then
            jinst = New InputAutomationRobotService_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

