' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses LocationPaintable

Type NullLocationPaintable Extends LocationPaintable

    Method jinit_NullLocationPaintable:NullLocationPaintable()
        Self.jinit_LocationPaintable()
        Return Self
    End Method
End Type

Type NullLocationPaintable_S
    Global jinst:NullLocationPaintable_S
    Field instanceC:NullLocationPaintable

    Function jc:NullLocationPaintable_S()
        If jinst = Null Then
            jinst = New NullLocationPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New NullLocationPaintable.jinit_NullLocationPaintable()
    End Method
    

    Function getInstance:NullLocationPaintable()
        Return NullLocationPaintable_S.jc().instanceC
    End Function
End Type

