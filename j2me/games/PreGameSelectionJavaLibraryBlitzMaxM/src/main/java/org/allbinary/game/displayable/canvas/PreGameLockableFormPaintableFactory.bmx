' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses ItemPaintableFactory PreGameLockablePaintable ScrollCurrentSelectionForm ItemPaintable PaintableForm Exception

Type PreGameLockableFormPaintableFactory Extends ItemPaintableFactory
    Field lockedIndex_PreGameLockableFormPaintableFactory:Int
    

    Method jinit_PreGameLockableFormPaintableFactory:PreGameLockableFormPaintableFactory(lockedIndex:Int)
        Self.jinit_ItemPaintableFactory()
        Self.lockedIndex_PreGameLockableFormPaintableFactory = lockedIndex
        Return Self
    End Method
    

    Method getInstanceItemPaintable:ItemPaintable(paintableForm_l:PaintableForm)
        Return New PreGameLockablePaintable.jinit_PreGameLockablePaintable(ScrollCurrentSelectionForm(paintableForm_l), Self.lockedIndex_PreGameLockableFormPaintableFactory)
    End Method
End Type

Type PreGameLockableFormPaintableFactory_S
    Global jinst:PreGameLockableFormPaintableFactory_S

    Function jc:PreGameLockableFormPaintableFactory_S()
        If jinst = Null Then
            jinst = New PreGameLockableFormPaintableFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

