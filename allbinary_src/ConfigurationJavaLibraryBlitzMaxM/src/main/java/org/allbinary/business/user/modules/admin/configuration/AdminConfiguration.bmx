' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.configuration
' juses AdminConfigurationInterface LogUtil CommonStrings ContextConfigurationInterface ContextConfigurationInterfaceFactory AdminConfigurationData Exception RequestParams HttpServletRequest HashMap ContextConfiguration ContextConfigurationDomDocumentMapping CryptFileWriter ContextConfigurationData ContextConfigurationPathUtil

Type AdminConfiguration Extends JObject Implements AdminConfigurationInterface
    Field logUtil_t:LogUtil
    Field commonStrings_AdminConfiguration_t:CommonStrings
    Field contextConfigurationInterface_AdminConfiguration_t:ContextConfigurationInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AdminConfiguration()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_AdminConfiguration_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_AdminConfiguration:AdminConfiguration()
        Self.jfields_AdminConfiguration()
        Self.logUtil_t.putF(Self.commonStrings_AdminConfiguration_t.START, Self, Self.commonStrings_AdminConfiguration_t.CONSTRUCTOR)
        Self.contextConfigurationInterface_AdminConfiguration_t = ContextConfigurationInterfaceFactory_S.getInstance().getInstance(AdminConfigurationData_S.jc().CONTEXTNAME)
        Return Self
    End Method
    

    Method jinit_AdminConfiguration:AdminConfiguration(request:HttpServletRequest)
        Self.jfields_AdminConfiguration()
        Self.logUtil_t.putF(Self.commonStrings_AdminConfiguration_t.START, Self, Self.commonStrings_AdminConfiguration_t.CONSTRUCTOR)
        Self.getFormData(New RequestParams.jinit_RequestParams(request).toHashMap())
        Return Self
    End Method
    

    Method jinit_AdminConfiguration:AdminConfiguration(storeHashMap:HashMap)
        Self.jfields_AdminConfiguration()
        Self.logUtil_t.putF(Self.commonStrings_AdminConfiguration_t.START, Self, Self.commonStrings_AdminConfiguration_t.CONSTRUCTOR)
        Self.getFormData(storeHashMap)
        Return Self
    End Method
    

    Method getFormData(storeHashMap:HashMap)
        Self.logUtil_t.putF(Self.commonStrings_AdminConfiguration_t.START, Self, "getFormData")
        Self.setContextConfigurationInterface(jcast_AdminConfiguration_contextconfigurationinterface(New ContextConfiguration.jinit_ContextConfiguration(storeHashMap)))
    End Method
    

    Method write()
        Local contextConfigurationDomDocumentMapping_l:ContextConfigurationDomDocumentMapping = New ContextConfigurationDomDocumentMapping.jinit_ContextConfigurationDomDocumentMapping(Self.getContextConfigurationInterface())
        Local cryptFileWriter_l:CryptFileWriter = New CryptFileWriter.jinit_CryptFileWriter(ContextConfigurationData_S.getInstance().UNCRYPTED_EXTENSION, ContextConfigurationData_S.getInstance().ENCRYPTED_EXTENSION)
        cryptFileWriter_l.write(ContextConfigurationPathUtil_S.getAbPath(AdminConfigurationData_S.jc().CONTEXTNAME), contextConfigurationDomDocumentMapping_l.toXmlDoc())
    End Method
    

    Method getContextConfigurationInterface:ContextConfigurationInterface()
        Return Self.contextConfigurationInterface_AdminConfiguration_t
    End Method
    

    Method setContextConfigurationInterface(contextConfigurationInterface_l:ContextConfigurationInterface)
        Self.contextConfigurationInterface_AdminConfiguration_t = contextConfigurationInterface_l
    End Method
End Type

Type AdminConfiguration_S
    Global jinst:AdminConfiguration_S

    Function jc:AdminConfiguration_S()
        If jinst = Null Then
            jinst = New AdminConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_AdminConfiguration_contextconfigurationinterface:ContextConfigurationInterface(o:Object)
    Return ContextConfigurationInterface(o)
End Function

