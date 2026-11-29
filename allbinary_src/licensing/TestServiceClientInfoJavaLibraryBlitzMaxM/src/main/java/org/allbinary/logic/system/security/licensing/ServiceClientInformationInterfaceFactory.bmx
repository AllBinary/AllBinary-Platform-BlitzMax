' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses TestClientInformation AbeClientInformationInterface

Type ServiceClientInformationInterfaceFactory Extends JObject

    Method jinit_ServiceClientInformationInterfaceFactory:ServiceClientInformationInterfaceFactory()
        Return Self
    End Method
End Type

Type ServiceClientInformationInterfaceFactory_S
    Global jinst:ServiceClientInformationInterfaceFactory_S
    Field instance:TestClientInformation

    Function jc:ServiceClientInformationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New ServiceClientInformationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TestClientInformation.jinit_TestClientInformation()
    End Method
    

    Function getInstance:AbeClientInformationInterface()
        Return ServiceClientInformationInterfaceFactory_S.jc().instance
    End Function
End Type

