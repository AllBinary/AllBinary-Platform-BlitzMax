' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses AllBinaryGameCanvas DisplayChangeEvent Exception NullPaintable

Type BaseMenuBehavior Extends JObject

    Method jinit_BaseMenuBehavior:BaseMenuBehavior()
        Return Self
    End Method
    

    Method onDisplayChangeEvent(allBinaryGameCanvas_l:AllBinaryGameCanvas, displayChangeEvent_l:DisplayChangeEvent)
    End Method
    

    Method initSpecialPaint(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        allBinaryGameCanvas_l.setNonBotPaintableP(NullPaintable_S.getInstance())
    End Method
    

    Method initMenu(allBinaryGameCanvas_l:AllBinaryGameCanvas)
    End Method
    

    Method updateMenu(allBinaryGameCanvas_l:AllBinaryGameCanvas)
    End Method
    

    Method popupMenu(allBinaryGameCanvas_l:AllBinaryGameCanvas)
    End Method
    

    Method closeMenu(allBinaryGameCanvas_l:AllBinaryGameCanvas)
    End Method
End Type

Type BaseMenuBehavior_S
    Global jinst:BaseMenuBehavior_S
    Field instance:BaseMenuBehavior

    Function jc:BaseMenuBehavior_S()
        If jinst = Null Then
            jinst = New BaseMenuBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BaseMenuBehavior.jinit_BaseMenuBehavior()
    End Method
    

    Function getInstance:BaseMenuBehavior()
        Return BaseMenuBehavior_S.jc().instance
    End Function
End Type

