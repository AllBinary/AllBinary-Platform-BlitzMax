' Generated Code Do Not Modify
' package org.allbinary.input.automation.module
' juses

Type InputAutomationModuleData Extends JObject
    

    Method jinit_InputAutomationModuleData:InputAutomationModuleData()
        Return Self
    End Method
End Type

Type InputAutomationModuleData_S
    Global jinst:InputAutomationModuleData_S
    Field NAME:String
    Field MODULE_NAME_END:String

    Function jc:InputAutomationModuleData_S()
        If jinst = Null Then
            jinst = New InputAutomationModuleData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "INPUT_AUTOMATION_MODULE"
        Self.MODULE_NAME_END = " Module"
    End Method
End Type

