' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses

Type CustomDisplayable Extends JObject

    Method jinit_CustomDisplayable:CustomDisplayable()
        Return Self
    End Method
    

    Method setTitle(title:String)
    End Method
End Type

Type CustomDisplayable_S
    Global jinst:CustomDisplayable_S

    Function jc:CustomDisplayable_S()
        If jinst = Null Then
            jinst = New CustomDisplayable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

