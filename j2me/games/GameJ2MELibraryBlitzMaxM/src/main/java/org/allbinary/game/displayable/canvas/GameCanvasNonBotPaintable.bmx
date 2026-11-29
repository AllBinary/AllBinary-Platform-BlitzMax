' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses Paintable AllBinaryGameCanvas Graphics

Type GameCanvasNonBotPaintable Extends Paintable
    Field gameCanvas_GameCanvasNonBotPaintable:AllBinaryGameCanvas
    

    Method jinit_GameCanvasNonBotPaintable:GameCanvasNonBotPaintable(gameCanvas:AllBinaryGameCanvas)
        Self.jinit_Paintable()
        Self.gameCanvas_GameCanvasNonBotPaintable = gameCanvas
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.gameCanvas_GameCanvasNonBotPaintable.nonBotPaint(graphics_l)
    End Method
End Type

Type GameCanvasNonBotPaintable_S
    Global jinst:GameCanvasNonBotPaintable_S

    Function jc:GameCanvasNonBotPaintable_S()
        If jinst = Null Then
            jinst = New GameCanvasNonBotPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

