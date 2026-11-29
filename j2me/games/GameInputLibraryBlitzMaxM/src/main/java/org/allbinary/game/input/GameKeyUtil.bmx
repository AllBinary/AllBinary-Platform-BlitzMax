' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses Canvas

Type GameKeyUtil Extends JObject

    Method jinit_GameKeyUtil:GameKeyUtil()
        Return Self
    End Method
    

    Method isDirectionKey:Int(key:Int)
        If (((key = Canvas_S.jc().UP) Or (key = Canvas_S.jc().DOWN)) Or (key = Canvas_S.jc().LEFT)) Or (key = Canvas_S.jc().RIGHT) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
End Type

Type GameKeyUtil_S
    Global jinst:GameKeyUtil_S
    Field instance:GameKeyUtil

    Function jc:GameKeyUtil_S()
        If jinst = Null Then
            jinst = New GameKeyUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameKeyUtil.jinit_GameKeyUtil()
    End Method
    

    Function getInstance:GameKeyUtil()
        Return GameKeyUtil_S.jc().instance
    End Function
End Type

