' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.info
' juses BasicEmailInfo LogUtil LogConfigTypes LogConfigTypeFactory CommonStrings Exception AdminConfiguration AdminConfigurationInterface ContextConfigurationInterface EmailServerConfigurationInterface

Type AdminEmailInfo Extends BasicEmailInfo
    ' logUtil is the field of BasicEmailInfo

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AdminEmailInfo()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AdminEmailInfo:AdminEmailInfo(subject:String, textBody:String)
        Self.jinit_BasicEmailInfo(subject, textBody)
        Self.jfields_AdminEmailInfo()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF(commonStrings_l.START, Self, commonStrings_l.CONSTRUCTOR)
        End If
        Self.init()
        Return Self
    End Method
    

    Method init()
        Local adminConfigurationInterface_l:AdminConfigurationInterface = AdminConfigurationInterface(New AdminConfiguration.jinit_AdminConfiguration())
        Local contextConfigurationInterface_l:ContextConfigurationInterface = adminConfigurationInterface_l.getContextConfigurationInterface()
        Local emailServerConfigurationInterface_l:EmailServerConfigurationInterface = contextConfigurationInterface_l.getEmailServerConfigurationInterface()
        Self.setEmailServerConfigurationInterface(emailServerConfigurationInterface_l)
    End Method
End Type

Type AdminEmailInfo_S
    Global jinst:AdminEmailInfo_S

    Function jc:AdminEmailInfo_S()
        If jinst = Null Then
            jinst = New AdminEmailInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

