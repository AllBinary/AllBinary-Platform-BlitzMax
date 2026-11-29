' Generated Code Do Not Modify
' package org.allbinary.business.installer
' juses JInteger HashMap

Type Portion Extends JObject
    Field current_Portion:JInteger
    Field total_Portion:JInteger
    

    Method jinit_Portion:Portion(hashMap_l:HashMap)
        Self.current_Portion = JInteger(hashMap_l.get("current"))
        Self.total_Portion = JInteger(hashMap_l.get("total"))
        Return Self
    End Method
    

    Method getCurrent:JInteger()
        Return Self.current_Portion
    End Method
    

    Method getTotal:JInteger()
        Return Self.total_Portion
    End Method
End Type

Type Portion_S
    Global jinst:Portion_S

    Function jc:Portion_S()
        If jinst = Null Then
            jinst = New Portion_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

