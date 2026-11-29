' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ABCustomItem Exception

Type ItemIndexDx Extends JObject

    Method jinit_ItemIndexDx:ItemIndexDx()
        Return Self
    End Method
    

    Method getDx:Int(index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return 0
    End Method
End Type

Type ItemIndexDx_S
    Global jinst:ItemIndexDx_S
    Field instance:ItemIndexDx

    Function jc:ItemIndexDx_S()
        If jinst = Null Then
            jinst = New ItemIndexDx_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ItemIndexDx.jinit_ItemIndexDx()
    End Method
    

    Function getInstance:ItemIndexDx()
        Return ItemIndexDx_S.jc().instance
    End Function
End Type

