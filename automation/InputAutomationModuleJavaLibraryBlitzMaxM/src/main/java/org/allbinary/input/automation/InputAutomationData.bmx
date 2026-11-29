' Generated Code Do Not Modify
' package org.allbinary.input.automation
' juses

Type InputAutomationData Extends JObject
    

    Method jinit_InputAutomationData:InputAutomationData()
        Return Self
    End Method
End Type

Type InputAutomationData_S
    Global jinst:InputAutomationData_S
    Field NAME:String
    Field INSTALLATION:String

    Function jc:InputAutomationData_S()
        If jinst = Null Then
            jinst = New InputAutomationData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "INPUT_AUTOMATION"
        Self.INSTALLATION = "INPUT_AUTOMATION_INSTALLATION"
    End Method
End Type

