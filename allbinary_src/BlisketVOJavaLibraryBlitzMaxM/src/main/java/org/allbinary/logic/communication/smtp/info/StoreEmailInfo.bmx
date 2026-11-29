' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.info
' juses BasicEmailInfo LogUtil StoreFrontInterface LogConfigTypes LogConfigTypeFactory CommonStrings Exception ContextConfigurationInterface EmailServerConfigurationInterface

Type StoreEmailInfo Extends BasicEmailInfo
    ' logUtil is the field of BasicEmailInfo
    Field storeFrontInterface_StoreEmailInfo_t:StoreFrontInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreEmailInfo()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StoreEmailInfo:StoreEmailInfo(storeFrontInterface_l:StoreFrontInterface, subject:String, textBody:String)
        Self.jinit_BasicEmailInfo(subject, textBody)
        Self.jfields_StoreEmailInfo()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF(commonStrings_l.START, Self, commonStrings_l.CONSTRUCTOR)
        End If
        Self.storeFrontInterface_StoreEmailInfo_t = storeFrontInterface_l
        Self.init()
        Return Self
    End Method
    

    Method init()
        Local contextConfigurationInterface_l:ContextConfigurationInterface = Self.storeFrontInterface_StoreEmailInfo_t.getContextConfigurationInterface()
        Local emailServerConfigurationInterface_l:EmailServerConfigurationInterface = contextConfigurationInterface_l.getEmailServerConfigurationInterface()
        Self.setEmailServerConfigurationInterface(emailServerConfigurationInterface_l)
    End Method
End Type

Type StoreEmailInfo_S
    Global jinst:StoreEmailInfo_S

    Function jc:StoreEmailInfo_S()
        If jinst = Null Then
            jinst = New StoreEmailInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

