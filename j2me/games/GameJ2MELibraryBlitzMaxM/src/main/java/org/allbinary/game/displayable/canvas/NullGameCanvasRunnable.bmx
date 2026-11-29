' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses GameCanvasRunnableInterface GameStateFactory StringUtil Exception CommandListener StdUtil ABHashtable GameState Item Graphics Thread

Type NullGameCanvasRunnable Extends JObject Implements GameCanvasRunnableInterface
    Field gameStateFactory_t:GameStateFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NullGameCanvasRunnable()
        Self.gameStateFactory_t = GameStateFactory_S.getInstance()
    End Method

    Method jinit_NullGameCanvasRunnable:NullGameCanvasRunnable()
        Self.jfields_NullGameCanvasRunnable()
        Return Self
    End Method
    

    Method getTitle:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method isInitialized:Int()
        Return False
    End Method
    

    Method isPaused:Int()
        Return False
    End Method
    

    Method unPause()
    End Method
    

    Method pause()
    End Method
    

    Method isHighScoreSubmitted:Int()
        Return False
    End Method
    

    Method setHighScoreSubmitted(highScoreSubmitted:Int)
    End Method
    

    Method processGameOver()
    End Method
    

    Method isGameOver:Int()
        Return False
    End Method
    

    Method initCommands(cmdListener:CommandListener)
    End Method
    

    Method getCurrentStateHashtable:ABHashtable()
        Return StdUtil_S.getInstance().NULL_TABLE
    End Method
    

    Method getLoadStateHashtable:ABHashtable()
        Return StdUtil_S.getInstance().NULL_TABLE
    End Method
    

    Method setLoadStateHashtable(hashtable:ABHashtable)
    End Method
    

    Method getType:Int()
        Return -1
    End Method
    

    Method setGameState(gameState_l:GameState)
    End Method
    

    Method getGameState:GameState()
        Return Self.gameStateFactory_t.NO_GAME_STATE
    End Method
    

    Method itemStateChanged(item_l:Item)
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
    

    Method isRunning:Int()
        Return False
    End Method
    

    Method setRunning(isRunning:Int)
    End Method
    

    Method setThread(thread_l:Thread)
    End Method
    

    Method run()
    End Method
End Type

Type NullGameCanvasRunnable_S
    Global jinst:NullGameCanvasRunnable_S
    Field NULL_GAME_CANVAS_RUNNABLE:NullGameCanvasRunnable

    Function jc:NullGameCanvasRunnable_S()
        If jinst = Null Then
            jinst = New NullGameCanvasRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_GAME_CANVAS_RUNNABLE = New NullGameCanvasRunnable.jinit_NullGameCanvasRunnable()
    End Method
End Type

