' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses LogUtil ResourceUtil StringUtil CommonStrings Exception

Type PartnerIdentifierFileUtil Extends JObject
    Field logUtil_t:LogUtil
    Field FILE_NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PartnerIdentifierFileUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.FILE_NAME = "partner.txt"
    End Method

    Method jinit_PartnerIdentifierFileUtil:PartnerIdentifierFileUtil()
        Self.jfields_PartnerIdentifierFileUtil()
        Return Self
    End Method
    

    Method get:String()
        Try
            Local resourceUtil_l:ResourceUtil = ResourceUtil_S.getInstance()
            Local partnerString:String = StringUtil_S.getInstance().EMPTY_STRING
            Return partnerString
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET, e)
            Return StringUtil_S.getInstance().NULL_STRING
        End Try
        Return ""
    End Method
End Type

Type PartnerIdentifierFileUtil_S
    Global jinst:PartnerIdentifierFileUtil_S
    Field instance:PartnerIdentifierFileUtil

    Function jc:PartnerIdentifierFileUtil_S()
        If jinst = Null Then
            jinst = New PartnerIdentifierFileUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PartnerIdentifierFileUtil.jinit_PartnerIdentifierFileUtil()
    End Method
    

    Function getInstance:PartnerIdentifierFileUtil()
        Return PartnerIdentifierFileUtil_S.jc().instance
    End Function
End Type

