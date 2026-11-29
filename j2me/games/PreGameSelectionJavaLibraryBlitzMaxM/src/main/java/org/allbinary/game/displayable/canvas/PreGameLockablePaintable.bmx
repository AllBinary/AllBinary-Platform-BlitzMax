' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses LockablePaintable ScrollCurrentSelectionForm GameFeatureImageCacheFactory LockedResources Exception LockedUtil Graphics

Type PreGameLockablePaintable Extends LockablePaintable
    Field halfWidth_PreGameLockablePaintable:Int
    Field paintableForm_PreGameLockablePaintable:ScrollCurrentSelectionForm
    

    Method jinit_PreGameLockablePaintable:PreGameLockablePaintable(paintableForm:ScrollCurrentSelectionForm, lockedIndex:Int)
        Self.jinit_LockablePaintable(lockedIndex)
        Self.paintableForm_PreGameLockablePaintable = paintableForm
        Self.halfWidth_PreGameLockablePaintable = GameFeatureImageCacheFactory_S.getInstance().getWithKey(LockedResources_S.getInstance().LOCKED_DEMO_GAME_FEATURE_RESOURCE).getWidth() / 2
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics, currentIndex:Int, x:Int, y:Int)
        If LockedUtil_S.getInstance().isLocked() And (Self.getPaintableForm().getSelectedIndex() >= Self.getLockedIndex()) Then
            Self.getAnimation().paintXY(graphics_l, Self.getPaintableForm().getDx() - Self.halfWidth_PreGameLockablePaintable, Self.getPaintableForm().getDy() + 34)
        End If
    End Method
    

    Method getPaintableForm:ScrollCurrentSelectionForm()
        Return Self.paintableForm_PreGameLockablePaintable
    End Method
End Type

Type PreGameLockablePaintable_S
    Global jinst:PreGameLockablePaintable_S

    Function jc:PreGameLockablePaintable_S()
        If jinst = Null Then
            jinst = New PreGameLockablePaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

