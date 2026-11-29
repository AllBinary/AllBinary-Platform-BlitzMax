' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses LogUtil Exception AllBinaryGameCanvas NullPaintable CommonStrings GameTypeFactory AbeClientInformationInterface

Type DemoGameBehavior Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DemoGameBehavior()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_DemoGameBehavior:DemoGameBehavior()
        Self.jfields_DemoGameBehavior()
        Return Self
    End Method
    

    Method init()
    End Method
    

    Method pause(allBinaryGameCanvas_l:AllBinaryGameCanvas)
    End Method
    

    Method unPause(allBinaryGameCanvas_l:AllBinaryGameCanvas)
    End Method
    

    Method updateTouch(allBinaryGameCanvas_l:AllBinaryGameCanvas)
    End Method
    

    Method updateScreenButtonPaintable(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        allBinaryGameCanvas_l.setTouchPaintableP(NullPaintable_S.getInstance())
    End Method
    

    Method setGameState(allBinaryGameCanvas_l:AllBinaryGameCanvas)
    End Method
    

    Method removeAllGameKeyInputListeners(allBinaryGameCanvas_l:AllBinaryGameCanvas)
    End Method
    

    Method updateEndGameProcessor(allBinaryGameCanvas_l:AllBinaryGameCanvas)
    End Method
    

    Method buildGame(allBinaryGameCanvas_l:AllBinaryGameCanvas)
    End Method
    

    Method run(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Self.logUtil_t.putF(GameTypeFactory_S.getInstance().BOT.toString(), Self, commonStrings_l.RUN)
    End Method
    

    Method setHighScore(abeClientInformation:AbeClientInformationInterface, allBinaryGameCanvas_l:AllBinaryGameCanvas, name:String, score:Long, autoSubmit:Int, isLast:Int)
    End Method
End Type

Type DemoGameBehavior_S
    Global jinst:DemoGameBehavior_S
    Field instance:DemoGameBehavior

    Function jc:DemoGameBehavior_S()
        If jinst = Null Then
            jinst = New DemoGameBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DemoGameBehavior.jinit_DemoGameBehavior()
    End Method
    

    Function getInstance:DemoGameBehavior()
        Return DemoGameBehavior_S.jc().instance
    End Function
End Type

