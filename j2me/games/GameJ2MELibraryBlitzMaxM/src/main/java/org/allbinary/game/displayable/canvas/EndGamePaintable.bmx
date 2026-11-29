' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses Paintable AllBinaryGameCanvas Graphics

Type EndGamePaintable Extends Paintable
    Field gameCanvas_EndGamePaintable:AllBinaryGameCanvas
    

    Method jinit_EndGamePaintable:EndGamePaintable(gameCanvas:AllBinaryGameCanvas)
        Self.jinit_Paintable()
        Self.gameCanvas_EndGamePaintable = gameCanvas
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.gameCanvas_EndGamePaintable.paintGameOver(graphics_l)
    End Method
End Type

Type EndGamePaintable_S
    Global jinst:EndGamePaintable_S

    Function jc:EndGamePaintable_S()
        If jinst = Null Then
            jinst = New EndGamePaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

