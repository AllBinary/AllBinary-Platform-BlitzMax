' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses GraphicItemInterface CanvasJPanel

Interface GraphicsItemInterfaceFactoryInterface
    Method getInstance:GraphicItemInterface(canvasJPanel_l:CanvasJPanel)
End Interface

Type GraphicsItemInterfaceFactoryInterface_S
    Global jinst:GraphicsItemInterfaceFactoryInterface_S

    Function jc:GraphicsItemInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New GraphicsItemInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

