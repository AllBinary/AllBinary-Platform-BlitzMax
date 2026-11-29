' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses InitUpdatePaintable

Type NullInitUpdatePaintable Extends InitUpdatePaintable
    

    Method jinit_NullInitUpdatePaintable:NullInitUpdatePaintable()
        Self.jinit_InitUpdatePaintable()
        Return Self
    End Method
End Type

Type NullInitUpdatePaintable_S
    Global jinst:NullInitUpdatePaintable_S
    Field SINGLETON:NullInitUpdatePaintable

    Function jc:NullInitUpdatePaintable_S()
        If jinst = Null Then
            jinst = New NullInitUpdatePaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New NullInitUpdatePaintable.jinit_NullInitUpdatePaintable()
    End Method
    

    Function getInstance:InitUpdatePaintable()
        Return NullInitUpdatePaintable_S.jc().SINGLETON
    End Function
End Type

