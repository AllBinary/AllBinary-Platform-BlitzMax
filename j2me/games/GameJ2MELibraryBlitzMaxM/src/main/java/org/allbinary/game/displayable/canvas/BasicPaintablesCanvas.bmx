' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses GameCommandCanvas Paintable ColorFillBasePaintable ColorFillPaintableFactory CommandListener AllBinaryGameLayerManager Exception Graphics

Type BasicPaintablesCanvas Extends GameCommandCanvas
    Field paintableArray_BasicPaintablesCanvas:Paintable[]
    Field colorFillPaintable_BasicPaintablesCanvas:ColorFillBasePaintable
    

    Method jinit_BasicPaintablesCanvas:BasicPaintablesCanvas(cmdListener:CommandListener, name:String, allBinaryGameLayerManager_l:AllBinaryGameLayerManager, paintableArray:Paintable[])
        Self.jinit_GameCommandCanvas(cmdListener, name, allBinaryGameLayerManager_l.getBackgroundBasicColor(), allBinaryGameLayerManager_l.getForegroundBasicColor())
        Self.paintableArray_BasicPaintablesCanvas = paintableArray
        Self.colorFillPaintable_BasicPaintablesCanvas = ColorFillPaintableFactory_S.getInstance().getInstance(allBinaryGameLayerManager_l.getBackgroundBasicColor(), False)
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.colorFillPaintable_BasicPaintablesCanvas.paint(graphics_l)
        graphics_l.setColor(Self.foregroundColor)
        If 1 Then
            Local index:Int = Self.paintableArray_BasicPaintablesCanvas.Length - 1
            #jl1
            While index >= 0
            Self.paintableArray_BasicPaintablesCanvas[index].paint(graphics_l)
                index :- 1
            Wend
        End If
        Super.paint(graphics_l)
    End Method
End Type

Type BasicPaintablesCanvas_S
    Global jinst:BasicPaintablesCanvas_S

    Function jc:BasicPaintablesCanvas_S()
        If jinst = Null Then
            jinst = New BasicPaintablesCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

