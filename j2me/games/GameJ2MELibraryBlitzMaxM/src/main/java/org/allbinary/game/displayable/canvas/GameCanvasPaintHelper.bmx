' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses ProcessPaintable AllBinaryGameCanvas Graphics

Type GameCanvasPaintHelper Extends ProcessPaintable
    Field gameCanvas_GameCanvasPaintHelper:AllBinaryGameCanvas
    

    Method jinit_GameCanvasPaintHelper:GameCanvasPaintHelper(gameCanvas:AllBinaryGameCanvas)
        Self.jinit_ProcessPaintable()
        Self.gameCanvas_GameCanvasPaintHelper = gameCanvas
        Return Self
    End Method
    

    Method process()
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.gameCanvas_GameCanvasPaintHelper.draw(graphics_l)
    End Method
End Type

Type GameCanvasPaintHelper_S
    Global jinst:GameCanvasPaintHelper_S

    Function jc:GameCanvasPaintHelper_S()
        If jinst = Null Then
            jinst = New GameCanvasPaintHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

