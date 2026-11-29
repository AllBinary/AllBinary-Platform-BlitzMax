' Generated Code Do Not Modify
' package org.allbinary.input.automation.module
' juses

Type InputAutomationModulesData Extends JObject
    

    Method jinit_InputAutomationModulesData:InputAutomationModulesData()
        Return Self
    End Method
End Type

Type InputAutomationModulesData_S
    Global jinst:InputAutomationModulesData_S
    Field NAME:String

    Function jc:InputAutomationModulesData_S()
        If jinst = Null Then
            jinst = New InputAutomationModulesData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "INPUT_AUTOMATION_MODULES"
    End Method
End Type

