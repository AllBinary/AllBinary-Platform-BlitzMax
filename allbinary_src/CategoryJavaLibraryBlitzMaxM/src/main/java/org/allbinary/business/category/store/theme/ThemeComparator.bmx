' Generated Code Do Not Modify
' package org.allbinary.business.category.store.theme
' juses Comparator

Type ThemeComparator Extends JObject Implements Comparator
    

    Method jinit_ThemeComparator:ThemeComparator()
        Return Self
    End Method
    

    Method compare:Int(anyType:Object, object2:Object)
        Local string__l:String = String(anyType)
        Local string2:String = String(object2)
        Return (string__l).Compare(string2)
    End Method
End Type

Type ThemeComparator_S
    Global jinst:ThemeComparator_S

    Function jc:ThemeComparator_S()
        If jinst = Null Then
            jinst = New ThemeComparator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

