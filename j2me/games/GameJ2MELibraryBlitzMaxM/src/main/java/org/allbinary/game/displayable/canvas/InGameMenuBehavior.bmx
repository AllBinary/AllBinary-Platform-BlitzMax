' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses BaseMenuBehavior AllBinaryGameCanvas DisplayChangeEvent Exception GameCanvasNonBotPaintable

Type InGameMenuBehavior Extends BaseMenuBehavior

    Method jinit_InGameMenuBehavior:InGameMenuBehavior()
        Self.jinit_BaseMenuBehavior()
        Return Self
    End Method
    

    Method onDisplayChangeEvent(allBinaryGameCanvas_l:AllBinaryGameCanvas, displayChangeEvent_l:DisplayChangeEvent)
        allBinaryGameCanvas_l.updateMenuFromEvent(displayChangeEvent_l)
    End Method
    

    Method initSpecialPaint(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        allBinaryGameCanvas_l.setNonBotPaintableP(New GameCanvasNonBotPaintable.jinit_GameCanvasNonBotPaintable(allBinaryGameCanvas_l))
    End Method
    

    Method initMenu(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        allBinaryGameCanvas_l.initMenu2()
    End Method
    

    Method updateMenu(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        allBinaryGameCanvas_l.initMenu2()
    End Method
    

    Method popupMenu(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        allBinaryGameCanvas_l.popupMenu2()
    End Method
    

    Method closeMenu(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        allBinaryGameCanvas_l.closeMenu2()
    End Method
End Type

Type InGameMenuBehavior_S
    Global jinst:InGameMenuBehavior_S
    Field instanceC:InGameMenuBehavior

    Function jc:InGameMenuBehavior_S()
        If jinst = Null Then
            jinst = New InGameMenuBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New InGameMenuBehavior.jinit_InGameMenuBehavior()
    End Method
    

    Function getInstance:InGameMenuBehavior()
        Return InGameMenuBehavior_S.jc().instanceC
    End Function
End Type

