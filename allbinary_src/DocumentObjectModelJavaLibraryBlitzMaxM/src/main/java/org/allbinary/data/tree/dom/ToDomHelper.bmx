' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses StringUtil

Type ToDomHelper Extends JObject
    

    Method jinit_ToDomHelper:ToDomHelper()
        Return Self
    End Method
End Type

Type ToDomHelper_S
    Global jinst:ToDomHelper_S

    Function jc:ToDomHelper_S()
        If jinst = Null Then
            jinst = New ToDomHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function convertNull:String(value:String)
        If value = Null Then
            value = StringUtil_S.getInstance().NULL_STRING
        End If
        Return value
    End Function
End Type

