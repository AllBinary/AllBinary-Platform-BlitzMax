' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses AbeClientInformation

Type InputAutomationClientInformation Extends AbeClientInformation
    

    Method jinit_InputAutomationClientInformation:InputAutomationClientInformation()
        Self.jinit_AbeClientInformation("InputAutomationTool", "0.0.1", "InputAutomationTool 0.0.1", "IA")
        Return Self
    End Method
End Type

Type InputAutomationClientInformation_S
    Global jinst:InputAutomationClientInformation_S

    Function jc:InputAutomationClientInformation_S()
        If jinst = Null Then
            jinst = New InputAutomationClientInformation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

