' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses Paintable

Type NullPaintable Extends Paintable
    

    Method jinit_NullPaintable:NullPaintable()
        Self.jinit_Paintable()
        Return Self
    End Method
End Type

Type NullPaintable_S
    Global jinst:NullPaintable_S
    Field SINGLETON:NullPaintable

    Function jc:NullPaintable_S()
        If jinst = Null Then
            jinst = New NullPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New NullPaintable.jinit_NullPaintable()
    End Method
    

    Function getInstance:Paintable()
        Return NullPaintable_S.jc().SINGLETON
    End Function
End Type

