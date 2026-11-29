' Generated Code Do Not Modify
' package org.allbinary.input.automation.module
' juses

Type NewInputAutomationModulesData Extends JObject
    

    Method jinit_NewInputAutomationModulesData:NewInputAutomationModulesData()
        Return Self
    End Method
End Type

Type NewInputAutomationModulesData_S
    Global jinst:NewInputAutomationModulesData_S
    Field NAME:String

    Function jc:NewInputAutomationModulesData_S()
        If jinst = Null Then
            jinst = New NewInputAutomationModulesData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "NEW_INPUT_AUTOMATION_MODULES"
    End Method
End Type

