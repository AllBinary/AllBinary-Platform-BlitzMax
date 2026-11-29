' Generated Code Do Not Modify
' package org.allbinary
' juses StringUtil

Type KotlinUtil Extends JObject

    Method jinit_KotlinUtil:KotlinUtil()
        Return Self
    End Method
End Type

Type KotlinUtil_S
    Global jinst:KotlinUtil_S

    Function jc:KotlinUtil_S()
        If jinst = Null Then
            jinst = New KotlinUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function isKotlin:Int()
        Return False
    End Function
    

    Function getShortName:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Function
End Type

