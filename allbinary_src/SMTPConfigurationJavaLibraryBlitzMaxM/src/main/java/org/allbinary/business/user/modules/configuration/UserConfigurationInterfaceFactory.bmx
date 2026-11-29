' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.configuration
' juses DomSearchHelper UserConfigurationData Node UserConfigurationView UserConfigurationInterface Document Exception AbPath URLGLOBALS FREEBLISKET_PATH_GLOBALS AbPathData CryptFileReader DomDocumentHelper UserRole UserConfiguration

Type UserConfigurationInterfaceFactory Extends JObject
    

    Method jinit_UserConfigurationInterfaceFactory:UserConfigurationInterfaceFactory()
        Return Self
    End Method
End Type

Type UserConfigurationInterfaceFactory_S
    Global jinst:UserConfigurationInterfaceFactory_S
    Field configurationName:String

    Function jc:UserConfigurationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New UserConfigurationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.configurationName = "DefaultUserConfiguration"
    End Method
    

    Function getInstance:UserConfigurationInterface(document_l:Document)
        Local configurationNode:Node = DomSearchHelper_S.getNode(UserConfigurationData_S.jc().NAME, document_l.getChildNodes())
        Return UserConfigurationInterface(New UserConfigurationView.jinit_UserConfigurationView(configurationNode).getUserConfigurationInterface())
    End Function
    

    Function getInstance:UserConfigurationInterface(userRole_l:UserRole)
        Local abPath_l:AbPath = New AbPath.jinit_AbPath(URLGLOBALS_S.getMainPath() + FREEBLISKET_PATH_GLOBALS_S.getInstance().USERCONFIGURATIONPATH, ((UserConfigurationInterfaceFactory_S.jc().configurationName + userRole_l.toString()) + AbPathData_S.getInstance().EXTENSION_SEP) + UserConfigurationData_S.jc().UNCRYPTED_EXTENSION)
        Local documentString:String = New CryptFileReader.jinit_CryptFileReader(UserConfigurationData_S.jc().UNCRYPTED_EXTENSION, UserConfigurationData_S.jc().ENCRYPTED_EXTENSION).get(abPath_l)
        Local document_l:Document = DomDocumentHelper_S.create(documentString)
        Return UserConfigurationInterfaceFactory_S.getInstance(document_l)
    End Function
    

    Function getInstance:UserConfigurationInterface()
        Return New UserConfiguration.jinit_UserConfiguration()
    End Function
End Type

