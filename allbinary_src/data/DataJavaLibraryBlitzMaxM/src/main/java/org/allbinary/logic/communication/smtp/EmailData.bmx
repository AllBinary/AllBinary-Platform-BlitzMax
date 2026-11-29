' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp
' juses

Type EmailData Extends JObject
    

    Method jinit_EmailData:EmailData()
        Return Self
    End Method
End Type

Type EmailData_S
    Global jinst:EmailData_S
    Field SERVER:String
    Field NAME:String
    Field FROM:String
    Field TO_:String
    Field CC:String
    Field BCC:String
    Field SUBJECT:String
    Field CONTENT:String

    Function jc:EmailData_S()
        If jinst = Null Then
            jinst = New EmailData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SERVER = "EMAIL_SERVER"
        Self.NAME = "EMAIL_NAME"
        Self.FROM = "EMAIL_FROM"
        Self.TO_ = "EMAIL_TO"
        Self.CC = "EMAIL_CC"
        Self.BCC = "EMAIL_BCC"
        Self.SUBJECT = "EMAIL_SUBJECT"
        Self.CONTENT = "EMAIL_CONTENT"
    End Method
End Type

