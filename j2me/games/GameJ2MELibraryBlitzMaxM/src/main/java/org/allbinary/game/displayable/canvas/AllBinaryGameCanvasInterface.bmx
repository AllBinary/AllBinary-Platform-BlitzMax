' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses DisplayableInterface AllBinaryGameLayerManager

Interface AllBinaryGameCanvasInterface Extends DisplayableInterface
    Method getLayerManager:AllBinaryGameLayerManager()
End Interface

Type AllBinaryGameCanvasInterface_S
    Global jinst:AllBinaryGameCanvasInterface_S

    Function jc:AllBinaryGameCanvasInterface_S()
        If jinst = Null Then
            jinst = New AllBinaryGameCanvasInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

