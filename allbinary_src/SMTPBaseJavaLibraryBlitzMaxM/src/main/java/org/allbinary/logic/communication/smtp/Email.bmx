' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp
' juses EmailInterface LogUtil CommonStrings MimeMessage Properties ByteArrayOutputStream Exception StringValidationUtil MimeBodyPart InternetHeaders Authenticator InternetAddress LogConfigTypes LogConfigTypeFactory StringUtil Session PrintStream Message MimeMultipart MessagingException StdUtil HashMap EmailData Address ModDomHelper Node Document

Type Email Extends JObject Implements EmailInterface
    Field logUtil_t:LogUtil
    Field commonStrings_Email_t:CommonStrings
    Field msg_Email:MimeMessage
    Field properties_Email_t:Properties
    Field bs_Email:ByteArrayOutputStream
    Field isDebug_Email:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Email()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_Email_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_Email:Email(from:String, to_:String, subject:String, server:String, textBody:String, htmlAttachment:String, contentBase:String)
        Self.jfields_Email()
        Self.isDebug_Email = False
        Self.init(from, to_, subject, server, textBody, htmlAttachment, contentBase)
        Return Self
    End Method
    

    Method jinit_Email:Email(from:String, to_:String, subject:String, server:String, textBody:String, htmlAttachment:String, contentBase:String, isDebug:Int)
        Self.jfields_Email()
        Self.isDebug_Email = isDebug
        Self.init(from, to_, subject, server, textBody, htmlAttachment, contentBase)
        Return Self
    End Method
    

    Method init(from:String, to_:String, subject:String, server:String, textBody:String, htmlAttachment:String, contentBase:String)
        Try
            Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
            Local mimeBodyParts:MimeBodyPart[] = New MimeBodyPart[JR.iifI((Not stringValidationUtil_l.isEmpty(htmlAttachment)), 2, 1)]
            mimeBodyParts[0] = New MimeBodyPart.jinit_MimeBodyPart()
            mimeBodyParts[0].setText(textBody)
            If (Not stringValidationUtil_l.isEmpty(htmlAttachment)) Then
                Local internetHeaders_l:InternetHeaders = New InternetHeaders.jinit_InternetHeaders()
                internetHeaders_l.addHeader("Content-Type", "text/html")
                If (Not stringValidationUtil_l.isEmpty(contentBase)) Then
                    internetHeaders_l.addHeader("Content-Base", contentBase)
                End If
                mimeBodyParts[1] = New MimeBodyPart.jinit_MimeBodyPart(internetHeaders_l, JR.string_getBytes(htmlAttachment))
            End If
            Self.init(server, Authenticator(Null), [InternetAddress(New InternetAddress.jinit_InternetAddress(from))], [InternetAddress(New InternetAddress.jinit_InternetAddress(to_))], InternetAddress[](Null), InternetAddress[](Null), subject, mimeBodyParts)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGINGERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "emailConstructor", e)
            End If
            Throw e
        End Try
    End Method
    

    Method init(server:String, authenticator_l:Authenticator, addresses_from:InternetAddress[], addresses_to:InternetAddress[], addresses_cc:InternetAddress[], addresses_bcc:InternetAddress[], subject:String, mimeBodyParts:MimeBodyPart[])
        Self.properties_Email_t = New Properties.jinit_Properties()
        Self.properties_Email_t.put(Email_S.jc().SMTP_HOST, server)
        Try
            Local hostName:String = StringUtil_S.getInstance().EMPTY_STRING
            If StringValidationUtil_S.getInstance().isEmpty(hostName) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGINGERROR) Then
                    Self.logUtil_t.putF("Unable to get HostName so using fake", Self, "init()")
                End If
                Self.properties_Email_t.put(Email_S.jc().SMTP_LOCAL_HOST, "FakeHostName")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGINGERROR) Then
                Self.logUtil_t.put("Continuing on Exception: Unable to get HostName", Self, "init()", e)
            End If
            Self.properties_Email_t.put(Email_S.jc().SMTP_LOCAL_HOST, "FakeHostName")
        End Try
        If Self.isDebug_Email Then
            Self.properties_Email_t.put(Email_S.jc().DEBUG, "true")
        End If
        Local session_l:Session = Session_S.getInstance(Self.properties_Email_t, authenticator_l)
        If Self.isDebug_Email Then
            session_l.setDebug(True)
            Self.bs_Email = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
            Local printStream_l:PrintStream = New PrintStream.jinit_PrintStream(Self.bs_Email)
            session_l.setDebugOut(printStream_l)
        End If
        Self.msg_Email = New MimeMessage.jinit_MimeMessage(session_l)
        Self.msg_Email.addFrom(addresses_from)
        Self.msg_Email.setRecipients(Message_S.jc().RecipientType.TO_, addresses_to)
        Self.msg_Email.setRecipients(Message_S.jc().RecipientType.CC, addresses_cc)
        Self.msg_Email.setRecipients(Message_S.jc().RecipientType.BCC, addresses_bcc)
        Self.msg_Email.setSubject(subject)
        Local mimeMultipart_l:MimeMultipart = New MimeMultipart.jinit_MimeMultipart()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < mimeBodyParts.Length
            mimeMultipart_l.addBodyPart(mimeBodyParts[i])
                i :+ 1
            Wend
        End If
        Self.msg_Email.setContent(mimeMultipart_l)
    End Method
    

    Method getMimeMessage:MimeMessage()
        Return Self.msg_Email
    End Method
    

    Method getDebugInfo:String()
        If Self.isDebug_Email Then
            Return ("More Logging Before This To Standard Out: " + JR.str(JR.newString(Self.bs_Email.toString())))
        Else
            Return "Debugging Is Off"
        End If
        Return ""
    End Method
    

    Method log:String()
        Return ("~nHashMap: " + Self.toHashMap().toString())
    End Method
    

    Method toHashMap:HashMap()
        Try
            Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
            hashMap_l.put(EmailData_S.jc().SERVER, String(Self.properties_Email_t.get(Email_S.jc().SMTP_HOST)))
            Local addresses:Address[] = Self.msg_Email.getFrom()
            If addresses <> Null Then
                If 1 Then
                    Local index:Int = 0
                    #jl2
                    While index < addresses.Length
                    hashMap_l.put(EmailData_S.jc().FROM, addresses[index].toString())
                        index :+ 1
                    Wend
                End If
            End If
            addresses = Self.msg_Email.getRecipients(Message_S.jc().RecipientType.TO_)
            If addresses <> Null Then
                If 1 Then
                    Local index:Int = 0
                    #jl3
                    While index < addresses.Length
                    hashMap_l.put(EmailData_S.jc().TO_, addresses[index].toString())
                        index :+ 1
                    Wend
                End If
            End If
            addresses = Self.msg_Email.getRecipients(Message_S.jc().RecipientType.CC)
            If addresses <> Null Then
                If 1 Then
                    Local index:Int = 0
                    #jl4
                    While index < addresses.Length
                    hashMap_l.put(EmailData_S.jc().CC, addresses[index].toString())
                        index :+ 1
                    Wend
                End If
            End If
            addresses = Self.msg_Email.getRecipients(Message_S.jc().RecipientType.BCC)
            If addresses <> Null Then
                If 1 Then
                    Local index:Int = 0
                    #jl5
                    While index < addresses.Length
                    hashMap_l.put(EmailData_S.jc().BCC, addresses[index].toString())
                        index :+ 1
                    Wend
                End If
            End If
            hashMap_l.put(EmailData_S.jc().SUBJECT, Self.msg_Email.getSubject())
            Local mimeMultipart_l:MimeMultipart = MimeMultipart(Self.msg_Email.getContent())
            If mimeMultipart_l <> Null Then
                If 1 Then
                    Local index:Int = 0
                    #jl6
                    While index < mimeMultipart_l.getCount()
                    Local content:String = String(mimeMultipart_l.getBodyPart(index).getContent())
                    hashMap_l.put(EmailData_S.jc().CONTENT, content)
                        index :+ 1
                    Wend
                End If
            End If
            Return hashMap_l
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_Email_t.EXCEPTION, Self, "toHashMap()", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, EmailData_S.jc().NAME, Self.toHashMap())
        Return node_l
    End Method
    

    Method toXmlDoc:Document()
        Throw New Exception.jinit_Exception(CommonStrings_S.getInstance().NOT_IMPLEMENTED)
    End Method
End Type

Type Email_S
    Global jinst:Email_S
    Field DEBUG:String
    Field SMTP_HOST:String
    Field SMTP_PORT:String
    Field SMTP_USER:String
    Field SMTP_RETURN_ADDRESS:String
    Field SMTP_LOCAL_HOST:String

    Function jc:Email_S()
        If jinst = Null Then
            jinst = New Email_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.DEBUG = "mail.debug"
        Self.SMTP_HOST = "mail.smtp.host"
        Self.SMTP_PORT = "mail.smtp.port"
        Self.SMTP_USER = "mail.smtp.user"
        Self.SMTP_RETURN_ADDRESS = "mail.from"
        Self.SMTP_LOCAL_HOST = "mail.smtp.localhost"
    End Method
End Type

