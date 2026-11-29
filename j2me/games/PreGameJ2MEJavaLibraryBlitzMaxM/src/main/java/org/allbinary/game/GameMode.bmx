' Generated Code Do Not Modify
' package org.allbinary.game
' juses StringUtil

Type GameMode Extends JObject
    Field name_GameMode:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameMode()
        Self.name_GameMode = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_GameMode:GameMode(name:String)
        Self.jfields_GameMode()
        Self.setName(name)
        Return Self
    End Method
    

    Method setName(name:String)
        Self.name_GameMode = name
    End Method
    

    Method getName:String()
        Return Self.name_GameMode
    End Method
    

    Method toString:String()
        Return Self.getName()
    End Method
End Type

Type GameMode_S
    Global jinst:GameMode_S
    Field NONE:GameMode
    Field SERVER:GameMode
    Field CLIENT:GameMode

    Function jc:GameMode_S()
        If jinst = Null Then
            jinst = New GameMode_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NONE = New GameMode.jinit_GameMode(StringUtil_S.getInstance().NULL_STRING)
        Self.SERVER = New GameMode.jinit_GameMode("Server")
        Self.CLIENT = New GameMode.jinit_GameMode("Client")
    End Method
End Type

