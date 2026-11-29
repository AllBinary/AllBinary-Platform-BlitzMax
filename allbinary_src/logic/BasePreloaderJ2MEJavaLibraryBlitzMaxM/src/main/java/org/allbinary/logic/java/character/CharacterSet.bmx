' Generated Code Do Not Modify
' package org.allbinary.logic.java.character
' juses

Type CharacterSet Extends JObject
    

    Method jinit_CharacterSet:CharacterSet()
        Return Self
    End Method
    

    Method toString:String()
        Return "Default Character Set: Empty Implementation"
    End Method
End Type

Type CharacterSet_S
    Global jinst:CharacterSet_S

    Function jc:CharacterSet_S()
        If jinst = Null Then
            jinst = New CharacterSet_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

