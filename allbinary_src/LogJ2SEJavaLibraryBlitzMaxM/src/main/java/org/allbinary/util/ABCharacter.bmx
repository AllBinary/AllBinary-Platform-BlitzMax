' Generated Code Do Not Modify
' package org.allbinary.util
' juses JCharacter

Type ABCharacter Extends JObject

    Method jinit_ABCharacter:ABCharacter()
        Return Self
    End Method
End Type

Type ABCharacter_S
    Global jinst:ABCharacter_S

    Function jc:ABCharacter_S()
        If jinst = Null Then
            jinst = New ABCharacter_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function toString:String(ch:Int)
        Return Chr(ch)
    End Function
End Type

