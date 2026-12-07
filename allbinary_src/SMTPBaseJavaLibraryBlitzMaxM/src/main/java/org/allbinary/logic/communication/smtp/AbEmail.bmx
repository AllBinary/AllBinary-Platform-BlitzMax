' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp
' juses EmailInterface Email LogConfigTypes LogConfigTypeFactory Exception MimeMessage HashMap Node Document

Type AbEmail Extends JObject Implements EmailInterface
    Field email_AbEmail_t:Email
    

    Method jinit_AbEmail:AbEmail(server:String, from:String, to_:String, subject:String, textBody:String, htmlAttachment:String, contentBase:String)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGINGERROR) Then
            Self.email_AbEmail_t = New Email.jinit_Email(from, to_, subject, server, textBody, htmlAttachment, contentBase, True)
        Else
            Self.email_AbEmail_t = New Email.jinit_Email(from, to_, subject, server, textBody, htmlAttachment, contentBase)
        End If
        Return Self
    End Method
    

    Method getMimeMessage:MimeMessage()
        Return Self.email_AbEmail_t.getMimeMessage()
    End Method
    

    Method getDebugInfo:String()
        Return Self.email_AbEmail_t.getDebugInfo()
    End Method
    

    Method log:String()
        Return Self.email_AbEmail_t.log()
    End Method
    

    Method toHashMap:HashMap()
        Return Self.email_AbEmail_t.toHashMap()
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Return Self.email_AbEmail_t.toXmlNode(document_l)
    End Method
    

    Method getEmail:Email()
        Return jcast_AbEmail_email(Self.email_AbEmail_t)
    End Method
    

    Method toXmlDoc:Document()
        Return Self.email_AbEmail_t.toXmlDoc()
    End Method
End Type

Type AbEmail_S
    Global jinst:AbEmail_S

    Function jc:AbEmail_S()
        If jinst = Null Then
            jinst = New AbEmail_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_AbEmail_email:Email(o:Object)
    Return Email(o)
End Function

