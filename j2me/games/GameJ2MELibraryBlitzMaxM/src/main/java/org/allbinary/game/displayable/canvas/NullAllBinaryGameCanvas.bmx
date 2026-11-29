' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses AllBinaryGameCanvasInterface RuntimeException AllBinaryGameLayerManager Command CommandListener

Type NullAllBinaryGameCanvas Extends JObject Implements AllBinaryGameCanvasInterface

    Method jinit_NullAllBinaryGameCanvas:NullAllBinaryGameCanvas()
        Return Self
    End Method
    

    Method getLayerManager:AllBinaryGameLayerManager()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method addCommand(cmd:Command)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getHeight:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getWidth:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method removeCommand(cmd:Command)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setCommandListener(l:CommandListener)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type NullAllBinaryGameCanvas_S
    Global jinst:NullAllBinaryGameCanvas_S
    Field NULL_ALLBINARY_GAME_CANVAS:NullAllBinaryGameCanvas

    Function jc:NullAllBinaryGameCanvas_S()
        If jinst = Null Then
            jinst = New NullAllBinaryGameCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_ALLBINARY_GAME_CANVAS = New NullAllBinaryGameCanvas.jinit_NullAllBinaryGameCanvas()
    End Method
End Type

