' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ItemPaintableFactory LockablePaintable ItemPaintable PaintableForm Exception

Type LockableFormPaintableFactory Extends ItemPaintableFactory
    Field lockedIndex_LockableFormPaintableFactory:Int
    

    Method jinit_LockableFormPaintableFactory:LockableFormPaintableFactory(lockedIndex:Int)
        Self.jinit_ItemPaintableFactory()
        Self.lockedIndex_LockableFormPaintableFactory = lockedIndex
        Return Self
    End Method
    

    Method getInstanceItemPaintable:ItemPaintable(paintableForm_l:PaintableForm)
        Return New LockablePaintable.jinit_LockablePaintable(Self.lockedIndex_LockableFormPaintableFactory)
    End Method
End Type

Type LockableFormPaintableFactory_S
    Global jinst:LockableFormPaintableFactory_S

    Function jc:LockableFormPaintableFactory_S()
        If jinst = Null Then
            jinst = New LockableFormPaintableFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

