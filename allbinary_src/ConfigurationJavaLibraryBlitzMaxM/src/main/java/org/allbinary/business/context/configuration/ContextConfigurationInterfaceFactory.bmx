' Generated Code Do Not Modify
' package org.allbinary.business.context.configuration
' juses ContextConfigurationData DomSearchHelper Node ContextConfigurationView ContextConfigurationInterface Document Exception ContextConfigurationPathUtil AbPath CryptFileReader DomDocumentHelper

Type ContextConfigurationInterfaceFactory Extends JObject
    

    Method jinit_ContextConfigurationInterfaceFactory:ContextConfigurationInterfaceFactory()
        Return Self
    End Method
    

    Method getInstance:ContextConfigurationInterface(document_l:Document)
        Local contextConfigurationData_l:ContextConfigurationData = ContextConfigurationData_S.getInstance()
        Local contextConfigurationNode:Node = DomSearchHelper_S.getNode(contextConfigurationData_l.NAME, document_l.getChildNodes())
        Return ContextConfigurationInterface(New ContextConfigurationView.jinit_ContextConfigurationView(contextConfigurationNode).getContextConfigurationInterface())
    End Method
    

    Method getInstance:ContextConfigurationInterface(contextName:String)
        Local abPath_l:AbPath = ContextConfigurationPathUtil_S.getAbPath(contextName)
        Local contextConfigurationData_l:ContextConfigurationData = ContextConfigurationData_S.getInstance()
        Local documentString:String = New CryptFileReader.jinit_CryptFileReader(contextConfigurationData_l.UNCRYPTED_EXTENSION, contextConfigurationData_l.ENCRYPTED_EXTENSION).get(abPath_l)
        Local document_l:Document = DomDocumentHelper_S.create(documentString)
        Return Self.getInstance(document_l)
    End Method
End Type

Type ContextConfigurationInterfaceFactory_S
    Global jinst:ContextConfigurationInterfaceFactory_S
    Field instance:ContextConfigurationInterfaceFactory

    Function jc:ContextConfigurationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New ContextConfigurationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ContextConfigurationInterfaceFactory.jinit_ContextConfigurationInterfaceFactory()
    End Method
    

    Function getInstance:ContextConfigurationInterfaceFactory()
        Return ContextConfigurationInterfaceFactory_S.jc().instance
    End Function
End Type

