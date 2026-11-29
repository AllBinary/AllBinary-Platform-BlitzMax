' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses GraphicsItemInterfaceFactoryInterface LinesGraphicItem GraphicItemInterface CanvasJPanel

Type LinesGraphicItemFactory Extends JObject Implements GraphicsItemInterfaceFactoryInterface

    Method jinit_LinesGraphicItemFactory:LinesGraphicItemFactory()
        Return Self
    End Method
    

    Method getInstance:GraphicItemInterface(canvasJPanel_l:CanvasJPanel)
        Return New LinesGraphicItem.jinit_LinesGraphicItem()
    End Method
End Type

Type LinesGraphicItemFactory_S
    Global jinst:LinesGraphicItemFactory_S

    Function jc:LinesGraphicItemFactory_S()
        If jinst = Null Then
            jinst = New LinesGraphicItemFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

