' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses ProcessPaintable NullCanvas Canvas Image NullImage CircularIndexUtil Exception AllBinaryGameCanvas MyCanvas Anchor Graphics

Type BufferedGameCanvasPaintHelper Extends ProcessPaintable
    Field gameCanvas_BufferedGameCanvasPaintHelper:Canvas
    Field offScreenImage_BufferedGameCanvasPaintHelper:Image[]
    Field previousImage_BufferedGameCanvasPaintHelper:Image
    Field circularIndexUtil_BufferedGameCanvasPaintHelper_t:CircularIndexUtil
    Field drawCircularIndexUtil_BufferedGameCanvasPaintHelper:CircularIndexUtil
    Field anchor_BufferedGameCanvasPaintHelper:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BufferedGameCanvasPaintHelper()
        Self.gameCanvas_BufferedGameCanvasPaintHelper = NullCanvas_S.jc().NULL_CANVAS
        Self.offScreenImage_BufferedGameCanvasPaintHelper = New Image[BufferedGameCanvasPaintHelper_S.jc().MAX_IMAGES]
        Self.previousImage_BufferedGameCanvasPaintHelper = NullImage_S.jc().NULL_IMAGE
        Self.circularIndexUtil_BufferedGameCanvasPaintHelper_t = CircularIndexUtil_S.createInstance(BufferedGameCanvasPaintHelper_S.jc().MAX_IMAGES)
        Self.drawCircularIndexUtil_BufferedGameCanvasPaintHelper = CircularIndexUtil_S.createInstanceAt(BufferedGameCanvasPaintHelper_S.jc().MAX_IMAGES - 1, BufferedGameCanvasPaintHelper_S.jc().MAX_IMAGES)
        Self.anchor_BufferedGameCanvasPaintHelper = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_BufferedGameCanvasPaintHelper:BufferedGameCanvasPaintHelper(gameCanvas:AllBinaryGameCanvas)
        Self.jinit_ProcessPaintable()
        Self.jfields_BufferedGameCanvasPaintHelper()
        Throw New Exception.jinit_Exception("No Longer Used")
        Return Self
    End Method
    

    Method process()
        Local myCanvas_l:MyCanvas = (MyCanvas(Self.gameCanvas_BufferedGameCanvasPaintHelper))
        myCanvas_l.draw(Image(JR.agetO(Self.offScreenImage_BufferedGameCanvasPaintHelper, Self.circularIndexUtil_BufferedGameCanvasPaintHelper_t.getIndex())).getGraphics())
        Self.circularIndexUtil_BufferedGameCanvasPaintHelper_t.next_()
        Self.drawCircularIndexUtil_BufferedGameCanvasPaintHelper.next_()
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.previousImage_BufferedGameCanvasPaintHelper = Image(JR.agetO(Self.offScreenImage_BufferedGameCanvasPaintHelper, Self.drawCircularIndexUtil_BufferedGameCanvasPaintHelper.getIndex()))
        graphics_l.drawImage(Self.previousImage_BufferedGameCanvasPaintHelper, 0, 0, Self.anchor_BufferedGameCanvasPaintHelper)
    End Method
End Type

Type BufferedGameCanvasPaintHelper_S
    Global jinst:BufferedGameCanvasPaintHelper_S
    Field MAX_IMAGES:Int

    Function jc:BufferedGameCanvasPaintHelper_S()
        If jinst = Null Then
            jinst = New BufferedGameCanvasPaintHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MAX_IMAGES = 4
    End Method
End Type

