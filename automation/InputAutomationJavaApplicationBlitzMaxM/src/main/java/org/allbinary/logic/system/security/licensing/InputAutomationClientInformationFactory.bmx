' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses InputAutomationClientInformation

Type InputAutomationClientInformationFactory Extends JObject

    Method jinit_InputAutomationClientInformationFactory:InputAutomationClientInformationFactory()
        Return Self
    End Method
End Type

Type InputAutomationClientInformationFactory_S
    Global jinst:InputAutomationClientInformationFactory_S
    Field instance:InputAutomationClientInformation

    Function jc:InputAutomationClientInformationFactory_S()
        If jinst = Null Then
            jinst = New InputAutomationClientInformationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InputAutomationClientInformation.jinit_InputAutomationClientInformation()
    End Method
    

    Function getInstance:InputAutomationClientInformation()
        Return InputAutomationClientInformationFactory_S.jc().instance
    End Function
End Type

