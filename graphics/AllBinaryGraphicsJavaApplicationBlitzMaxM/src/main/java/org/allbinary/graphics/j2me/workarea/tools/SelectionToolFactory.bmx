' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses GraphicsItemInterfaceFactoryInterface SelectionTool GraphicItemInterface CanvasJPanel

Type SelectionToolFactory Extends JObject Implements GraphicsItemInterfaceFactoryInterface

    Method jinit_SelectionToolFactory:SelectionToolFactory()
        Return Self
    End Method
    

    Method getInstance:GraphicItemInterface(canvasJPanel_l:CanvasJPanel)
        Return New SelectionTool.jinit_SelectionTool(canvasJPanel_l)
    End Method
End Type

Type SelectionToolFactory_S
    Global jinst:SelectionToolFactory_S

    Function jc:SelectionToolFactory_S()
        If jinst = Null Then
            jinst = New SelectionToolFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

