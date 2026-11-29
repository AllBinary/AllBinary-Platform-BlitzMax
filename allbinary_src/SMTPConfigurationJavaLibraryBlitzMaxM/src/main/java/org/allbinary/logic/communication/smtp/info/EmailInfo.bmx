' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.info
' juses LogUtil BasicEmailInfo LogConfigTypes LogConfigTypeFactory CommonStrings Exception

Type EmailInfo Extends JObject
    Field logUtil_t:LogUtil
    Field basicEmailInfo_EmailInfo_t:BasicEmailInfo
    Field htmlAttachment_EmailInfo:String
    Field contentBase_EmailInfo:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_EmailInfo()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_EmailInfo:EmailInfo(basicEmailInfo_l:BasicEmailInfo)
        Self.jfields_EmailInfo()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF(commonStrings_l.START, Self, commonStrings_l.CONSTRUCTOR)
        End If
        Self.init(basicEmailInfo_l, "", "")
        Return Self
    End Method
    

    Method jinit_EmailInfo:EmailInfo(basicEmailInfo_l:BasicEmailInfo, htmlAttachment:String, contentBase:String)
        Self.jfields_EmailInfo()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF(commonStrings_l.START, Self, commonStrings_l.CONSTRUCTOR)
        End If
        Self.init(basicEmailInfo_l, "", "")
        Return Self
    End Method
    

    Method init(basicEmailInfo_l:BasicEmailInfo, htmlAttachment:String, contentBase:String)
        Self.basicEmailInfo_EmailInfo_t = basicEmailInfo_l
        Self.htmlAttachment_EmailInfo = htmlAttachment
        Self.contentBase_EmailInfo = contentBase
    End Method
    

    Method getBasicEmailInfo:BasicEmailInfo()
        Return Self.basicEmailInfo_EmailInfo_t
    End Method
    

    Method getHtmlAttachment:String()
        Return Self.htmlAttachment_EmailInfo
    End Method
    

    Method getContentBase:String()
        Return Self.contentBase_EmailInfo
    End Method
    

    Method toString:String()
        Return ("Email Info: ~n " + Self.getBasicEmailInfo().toString())
    End Method
End Type

Type EmailInfo_S
    Global jinst:EmailInfo_S

    Function jc:EmailInfo_S()
        If jinst = Null Then
            jinst = New EmailInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

