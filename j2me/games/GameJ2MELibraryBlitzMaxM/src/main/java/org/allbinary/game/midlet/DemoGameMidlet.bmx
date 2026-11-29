' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses GameMidlet ClientInformationFactory ABHashtable Exception NullGameCanvasRunnable GameCanvasRunnableInterface AllBinaryGameLayerManager ProgressCanvasFactory ProgressCanvas PrimaryThreadPool DemoRunnable StdUtil CreateGameRunnable

Type DemoGameMidlet Extends GameMidlet
    

    Method jinit_DemoGameMidlet:DemoGameMidlet(clientInformationFactory_l:ClientInformationFactory)
        Self.jinit_GameMidlet(clientInformationFactory_l)
        Return Self
    End Method
    

    Method isContinue:Int()
        Local hashtable:ABHashtable = Self.getStartStateHashtable()
        If (hashtable <> Null) And (hashtable.size() > 0) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method getHighestLevel:Int()
        Return 1
    End Method
    

    Method createDemoGameCanvasRunnableInterface:GameCanvasRunnableInterface()
        Self.logUtil_t.putF(Self.commonStrings_t.NOT_IMPLEMENTED, Self, Self.commonStrings_t.CREATE)
        Return NullGameCanvasRunnable_S.jc().NULL_GAME_CANVAS_RUNNABLE
    End Method
    

    Method createGameCanvasRunnable:GameCanvasRunnableInterface(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method createGameCanvasRunnableInterface:GameCanvasRunnableInterface()
        Return Self.createGameCanvasRunnable(Self.createGameLayerManager())
    End Method
    

    Method demoSetup()
    End Method
    

    Method postDemoSetup()
    End Method
    

    Method setDemo()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "setDemo")
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        progressCanvas_l.start()
        PrimaryThreadPool_S.getInstance().runTask(New DemoRunnable.jinit_DemoRunnable(Self))
    End Method
    

    Method createGame()
        Local CREATE_GAME:String = "createGame"
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, CREATE_GAME)
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        progressCanvas_l.start()
        Local hashtable:ABHashtable = Self.getStartStateHashtable()
        Self.setStartStateHashtable(StdUtil_S.getInstance().NULL_TABLE)
        PrimaryThreadPool_S.getInstance().runTask(New CreateGameRunnable.jinit_CreateGameRunnable(Self, hashtable))
        Self.logUtil_t.putF(Self.commonStrings_t.END_, Self, CREATE_GAME)
    End Method
    

    Method isReady:Int()
        Return True
    End Method
End Type

Type DemoGameMidlet_S
    Global jinst:DemoGameMidlet_S

    Function jc:DemoGameMidlet_S()
        If jinst = Null Then
            jinst = New DemoGameMidlet_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

