' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses DemoGameBehavior GameAdStateFactory GameAdState Exception Features OpenGLFeatureFactory CurrentDisplayableFactory AllBinaryGameCanvas AbeClientInformationInterface

Type BaseGameBehavior Extends DemoGameBehavior

    Method jinit_BaseGameBehavior:BaseGameBehavior()
        Self.jinit_DemoGameBehavior()
        Return Self
    End Method
    

    Method init()
        Local gameAdState_l:GameAdState = GameAdStateFactory_S.getInstance().getCurrentInstance()
        gameAdState_l.playingAdState()
    End Method
    

    Method pause(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        Local features_l:Features = Features_S.getInstance()
        If features_l.isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL_AS_GAME_THREAD) Then
            Local currentDisplayableFactory_l:CurrentDisplayableFactory = CurrentDisplayableFactory_S.getInstance()
            currentDisplayableFactory_l.setRunnable(allBinaryGameCanvas_l.gamePauseRunnable)
        End If
    End Method
    

    Method unPause(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        If Features_S.getInstance().isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL_AS_GAME_THREAD) Then
            Local currentDisplayableFactory_l:CurrentDisplayableFactory = CurrentDisplayableFactory_S.getInstance()
            currentDisplayableFactory_l.setRunnable(allBinaryGameCanvas_l.gameRunnable)
            currentDisplayableFactory_l.setDisplayable(allBinaryGameCanvas_l)
        End If
    End Method
    

    Method updateTouch(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        allBinaryGameCanvas_l.updateTouch2()
    End Method
    

    Method updateScreenButtonPaintable(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        allBinaryGameCanvas_l.updateScreenButtonPaintable2()
    End Method
    

    Method setGameState(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        allBinaryGameCanvas_l.updateGameState()
    End Method
    

    Method removeAllGameKeyInputListeners(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        allBinaryGameCanvas_l.removeAllGameKeyInputListeners2()
    End Method
    

    Method updateEndGameProcessor(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        allBinaryGameCanvas_l.updateEndGameProcessor2()
    End Method
    

    Method buildGame(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        allBinaryGameCanvas_l.buildGame2()
    End Method
    

    Method run(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        allBinaryGameCanvas_l.run2()
    End Method
    

    Method setHighScore(abeClientInformation:AbeClientInformationInterface, allBinaryGameCanvas_l:AllBinaryGameCanvas, name:String, score:Long, autoSubmit:Int, isLast:Int)
        allBinaryGameCanvas_l.setHighScore2(abeClientInformation, name, score, autoSubmit, isLast)
    End Method
End Type

Type BaseGameBehavior_S
    Global jinst:BaseGameBehavior_S
    Field instanceC:BaseGameBehavior

    Function jc:BaseGameBehavior_S()
        If jinst = Null Then
            jinst = New BaseGameBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New BaseGameBehavior.jinit_BaseGameBehavior()
    End Method
    

    Function getInstance:DemoGameBehavior()
        Return BaseGameBehavior_S.jc().instanceC
    End Function
End Type

