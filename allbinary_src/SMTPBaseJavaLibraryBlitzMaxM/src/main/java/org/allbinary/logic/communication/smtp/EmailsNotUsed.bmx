' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp
' juses DomNodeInterface LogUtil CommonStrings BasicArrayList BasicArrayListD Exception LogConfigTypes LogConfigTypeFactory EmailData Node Email BasicErrorNodeUtil Document

Type EmailsNotUsed Extends JObject Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field emailInfoVector:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_EmailsNotUsed()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_EmailsNotUsed:EmailsNotUsed()
        Self.jfields_EmailsNotUsed()
        Self.emailInfoVector = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PAYMENT) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "toXmlNode")
            End If
            Local node_l:Node = document_l.createElement(EmailData_S.jc().NAME)
            Local size:Int = Self.emailInfoVector.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local email_l:Email = Email(Self.emailInfoVector.get(index))
                Local emailNode:Node = email_l.toXmlNode(document_l)
                If emailNode <> Null Then
                    node_l.appendChild(emailNode)
                End If
                    index :+ 1
                Wend
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PAYMENT) Then
                Self.logUtil_t.putF(Self.commonStrings_t.END_, Self, "toXmlNode()")
            End If
            Return node_l
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "toXmlNode()", e)
            End If
            Local error:String = "Error Processing Order.  Please contact us if error persists.<p/>"
            Return BasicErrorNodeUtil_S.get(document_l, error)
        End Try
        Return Null
    End Method
End Type

Type EmailsNotUsed_S
    Global jinst:EmailsNotUsed_S

    Function jc:EmailsNotUsed_S()
        If jinst = Null Then
            jinst = New EmailsNotUsed_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

