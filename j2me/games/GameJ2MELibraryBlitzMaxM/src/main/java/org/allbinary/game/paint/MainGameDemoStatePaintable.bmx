' Generated Code Do Not Modify
' package org.allbinary.game.paint
' juses Paintable Graphics

Type MainGameDemoStatePaintable Extends Paintable
    Field ownershipPaintableInterface_MainGameDemoStatePaintable:Paintable
    Field menuPaintableInterface_MainGameDemoStatePaintable:Paintable
    

    Method jinit_MainGameDemoStatePaintable:MainGameDemoStatePaintable(ownershipPaintableInterface:Paintable, menuPaintableInterface:Paintable)
        Self.jinit_Paintable()
        Self.ownershipPaintableInterface_MainGameDemoStatePaintable = ownershipPaintableInterface
        Self.menuPaintableInterface_MainGameDemoStatePaintable = menuPaintableInterface
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.menuPaintableInterface_MainGameDemoStatePaintable.paint(graphics_l)
        Self.ownershipPaintableInterface_MainGameDemoStatePaintable.paint(graphics_l)
    End Method
    

    Method getOwnershipPaintableInterface:Paintable()
        Return Self.ownershipPaintableInterface_MainGameDemoStatePaintable
    End Method
    

    Method getMenuPaintableInterface:Paintable()
        Return Self.menuPaintableInterface_MainGameDemoStatePaintable
    End Method
End Type

Type MainGameDemoStatePaintable_S
    Global jinst:MainGameDemoStatePaintable_S

    Function jc:MainGameDemoStatePaintable_S()
        If jinst = Null Then
            jinst = New MainGameDemoStatePaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

