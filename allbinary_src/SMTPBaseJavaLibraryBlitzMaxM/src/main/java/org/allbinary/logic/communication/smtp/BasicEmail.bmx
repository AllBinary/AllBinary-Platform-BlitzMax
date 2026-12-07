' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp
' juses EmailInterface AbEmail BasicEmailInfo EmailInfo Exception Email MimeMessage HashMap Node Document

Type BasicEmail Extends JObject Implements EmailInterface
    Field email_BasicEmail:AbEmail
    

    Method jinit_BasicEmail:BasicEmail(emailInfo_l:EmailInfo, to_:String)
        Local basicEmailInfo_l:BasicEmailInfo = emailInfo_l.getBasicEmailInfo()
        Self.email_BasicEmail = New AbEmail.jinit_AbEmail(basicEmailInfo_l.getEmailServerConfigurationInterface().getSmtpServer(), basicEmailInfo_l.getEmailServerConfigurationInterface().getAccountName(), to_, basicEmailInfo_l.getSubject(), basicEmailInfo_l.getTextBody(), emailInfo_l.getHtmlAttachment(), emailInfo_l.getContentBase())
        Return Self
    End Method
    

    Method getEmail:Email()
        Return jcast_BasicEmail_email(Self.email_BasicEmail.getEmail())
    End Method
    

    Method getMimeMessage:MimeMessage()
        Return Self.email_BasicEmail.getMimeMessage()
    End Method
    

    Method getDebugInfo:String()
        Return Self.email_BasicEmail.getDebugInfo()
    End Method
    

    Method log:String()
        Return Self.email_BasicEmail.log()
    End Method
    

    Method toHashMap:HashMap()
        Return Self.email_BasicEmail.toHashMap()
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Return Self.email_BasicEmail.toXmlNode(document_l)
    End Method
    

    Method toXmlDoc:Document()
        Return Self.email_BasicEmail.toXmlDoc()
    End Method
End Type

Type BasicEmail_S
    Global jinst:BasicEmail_S

    Function jc:BasicEmail_S()
        If jinst = Null Then
            jinst = New BasicEmail_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_BasicEmail_email:Email(o:Object)
    Return Email(o)
End Function

