' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.info
' juses LogUtil EmailServerConfigurationInterface LogConfigTypes LogConfigTypeFactory CommonStrings StringMaker CommonSeps RuntimeException Exception

Type BasicEmailInfo Extends JObject
    Field logUtil_t:LogUtil
    Field subject_BasicEmailInfo:String
    Field textBody_BasicEmailInfo:String
    Field emailServerConfigurationInterface_t:EmailServerConfigurationInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicEmailInfo()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasicEmailInfo:BasicEmailInfo(subject:String, textBody:String)
        Self.jfields_BasicEmailInfo()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF(commonStrings_l.START, Self, commonStrings_l.CONSTRUCTOR)
        End If
        Self.subject_BasicEmailInfo = subject
        Self.textBody_BasicEmailInfo = textBody
        Return Self
    End Method
    

    Method getSubject:String()
        Return Self.subject_BasicEmailInfo
    End Method
    

    Method getTextBody:String()
        Return Self.textBody_BasicEmailInfo
    End Method
    

    Method getEmailServerConfigurationInterface:EmailServerConfigurationInterface()
        Return Self.emailServerConfigurationInterface_t
    End Method
    

    Method setEmailServerConfigurationInterface(emailServerConfigurationInterface_l:EmailServerConfigurationInterface)
        Self.emailServerConfigurationInterface_t = emailServerConfigurationInterface_l
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.getEmailServerConfigurationInterface().toString())
        stringBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
        stringBuffer.append("Subject: ~n")
        stringBuffer.append(Self.getSubject())
        stringBuffer.append("~nText Body: ~n")
        stringBuffer.append(Self.getTextBody())
        Return stringBuffer.toString()
    End Method
    

    Method init()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type BasicEmailInfo_S
    Global jinst:BasicEmailInfo_S

    Function jc:BasicEmailInfo_S()
        If jinst = Null Then
            jinst = New BasicEmailInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

