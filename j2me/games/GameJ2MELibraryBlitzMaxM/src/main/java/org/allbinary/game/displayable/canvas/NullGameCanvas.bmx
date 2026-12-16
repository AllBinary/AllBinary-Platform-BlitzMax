' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses AllBinaryGameCanvas AllBinaryGameLayerManager LogUtil CommonStrings RuntimeException Exception NullUtil NullCommandListener NoHighScoresFactory BasicBuildGameInitializerFactory CommandListener Graphics

Type NullGameCanvas Extends AllBinaryGameCanvas
    Field runningNull_NullGameCanvas:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NullGameCanvas()
        Self.runningNull_NullGameCanvas = True
    End Method
    

    Method jinit_NullGameCanvas:NullGameCanvas(gameLayerManager:AllBinaryGameLayerManager)
        Self.jinit_AllBinaryGameCanvas(NullCommandListener_S.jc().NULL_COMMAND_LISTENER, gameLayerManager, NoHighScoresFactory_S.getInstance(), BasicBuildGameInitializerFactory_S.jc().NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY, False)
        Self.jfields_NullGameCanvas()
        Super.setWait(1200)
        Return Self
    End Method
    

    Method isGameOver:Int()
        Return False
    End Method
    

    Method setRunning(running:Int)
        Self.runningNull_NullGameCanvas = running
    End Method
    

    Method isRunning:Int()
        Return Self.runningNull_NullGameCanvas
    End Method
    

    Method pause()
        Self.setPaused(True)
    End Method
    

    Method unPause()
        Self.setPaused(False)
    End Method
    

    Method initCommands(cmdListener:CommandListener)
        Self.removeAllCommands()
        Self.setCommandListener(cmdListener)
    End Method
    

    Method buildGameInit(isProgress:Int)
    End Method
    

    Method draw(graphics_l:Graphics)
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START_RUNNABLE, Self, Self.commonStrings_t.RUN)
            Self.logUtil_t.putF(Self.commonStrings_t.END_RUNNABLE, Self, Self.commonStrings_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.RUN, e)
        End Try
    End Method
    

    Method getType:Int()
        Return NullGameCanvas_S.jc().TYPE_
    End Method
End Type

Type NullGameCanvas_S
    Global jinst:NullGameCanvas_S
    Field instance:Object
    Field NO_GAME:String
    Field TYPE_:Int

    Function jc:NullGameCanvas_S()
        If jinst = Null Then
            jinst = New NullGameCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
        Self.NO_GAME = "No Background Game"
        Self.TYPE_ = 1
    End Method
    

    Function createNull:NullGameCanvas()
        Try
            Return New NullGameCanvas.jinit_NullGameCanvas(AllBinaryGameLayerManager_S.getNullInstance())
        Catch e:Exception
            LogUtil_S.getInstance().put(CommonStrings_S.getInstance().EXCEPTION_t, "NullGameCanvas", CommonStrings_S.getInstance().GET_INSTANCE, e)
            Throw New RuntimeException.jinit_RuntimeException()
        End Try
        Return Null
    End Function
    

    Function getInstance:NullGameCanvas()
        If NullGameCanvas_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            NullGameCanvas_S.jc().instance = NullGameCanvas_S.createNull()
        End If
        Return NullGameCanvas(NullGameCanvas_S.jc().instance)
    End Function
    

    Function createCanvas:NullGameCanvas(gameLayerManager:AllBinaryGameLayerManager)
        Local nullGameCanvas_l:NullGameCanvas = New NullGameCanvas.jinit_NullGameCanvas(gameLayerManager)
        nullGameCanvas_l.setInitialized(True)
        nullGameCanvas_l.setTitle(NullGameCanvas_S.jc().NO_GAME)
        Return nullGameCanvas_l
    End Function
End Type

