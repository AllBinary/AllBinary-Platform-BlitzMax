' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ItemPaintable FeaturedAnimationInterfaceFactoryInterfaceFactory LockedResources Animation Exception LockedUtil Graphics

Type LockablePaintable Extends ItemPaintable
    Field animation_LockablePaintable_t:Animation
    Field lockedIndex_LockablePaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LockablePaintable()
        Self.animation_LockablePaintable_t = FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(LockedResources_S.getInstance().LOCKED_DEMO_GAME_FEATURE_RESOURCE).getInstance(0)
    End Method
    

    Method jinit_LockablePaintable:LockablePaintable(lockedIndex:Int)
        Self.jinit_ItemPaintable()
        Self.jfields_LockablePaintable()
        Self.lockedIndex_LockablePaintable = lockedIndex
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics, currentIndex:Int, x:Int, y:Int)
        If LockedUtil_S.getInstance().isLocked() And (currentIndex >= Self.getLockedIndex()) Then
            Self.getAnimation().paintXY(graphics_l, x, y)
        End If
    End Method
    

    Method getLockedIndex:Int()
        Return Self.lockedIndex_LockablePaintable
    End Method
    

    Method getAnimation:Animation()
        Return Self.animation_LockablePaintable_t
    End Method
End Type

Type LockablePaintable_S
    Global jinst:LockablePaintable_S

    Function jc:LockablePaintable_S()
        If jinst = Null Then
            jinst = New LockablePaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

