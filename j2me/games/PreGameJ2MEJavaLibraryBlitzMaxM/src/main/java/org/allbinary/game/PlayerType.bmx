' Generated Code Do Not Modify
' package org.allbinary.game
' juses StringUtil

Type PlayerType Extends JObject
    Field id_PlayerType:Int
    Field name_PlayerType:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlayerType()
        Self.name_PlayerType = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_PlayerType:PlayerType(name:String, value:Int)
        Self.jfields_PlayerType()
        Self.name_PlayerType = name
        Self.id_PlayerType = value
        Return Self
    End Method
    

    Method getId:Int()
        Return Self.id_PlayerType
    End Method
    

    Method getName:String()
        Return Self.name_PlayerType
    End Method
    

    Method toString:String()
        Return Self.getName()
    End Method
End Type

Type PlayerType_S
    Global jinst:PlayerType_S

    Function jc:PlayerType_S()
        If jinst = Null Then
            jinst = New PlayerType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

