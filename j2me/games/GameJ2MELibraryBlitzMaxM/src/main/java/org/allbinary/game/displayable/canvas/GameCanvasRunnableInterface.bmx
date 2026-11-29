' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses RunnableInterface PaintableInterface ItemStateListener GameStateCompositeInterface Exception CommandListener ABHashtable

Interface GameCanvasRunnableInterface Extends RunnableInterface, PaintableInterface, ItemStateListener, GameStateCompositeInterface
    Method getTitle:String()
    Method isInitialized:Int()
    Method isPaused:Int()
    Method unPause()
    Method pause()
    Method isHighScoreSubmitted:Int()
    Method setHighScoreSubmitted(highScoreSubmitted:Int)
    Method processGameOver()
    Method isGameOver:Int()
    Method initCommands(cmdListener:CommandListener)
    Method getCurrentStateHashtable:ABHashtable()
    Method getLoadStateHashtable:ABHashtable()
    Method setLoadStateHashtable(hashtable:ABHashtable)
    Method getType:Int()
End Interface

Type GameCanvasRunnableInterface_S
    Global jinst:GameCanvasRunnableInterface_S

    Function jc:GameCanvasRunnableInterface_S()
        If jinst = Null Then
            jinst = New GameCanvasRunnableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

