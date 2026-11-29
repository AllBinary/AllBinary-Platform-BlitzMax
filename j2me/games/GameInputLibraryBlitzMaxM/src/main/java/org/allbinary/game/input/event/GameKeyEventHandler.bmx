' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses LogUtil CommonStrings PressGameKeyEventHandler UpGameKeyEventHandler DownGameKeyEventHandler EventListenerInterface

Type GameKeyEventHandler Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_GameKeyEventHandler_t:CommonStrings
    Field pressGameKeyEventHandler_GameKeyEventHandler_t:PressGameKeyEventHandler
    Field upGameKeyEventHandler_GameKeyEventHandler_t:UpGameKeyEventHandler
    Field downGameKeyEventHandler_GameKeyEventHandler_t:DownGameKeyEventHandler

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameKeyEventHandler()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_GameKeyEventHandler_t = CommonStrings_S.getInstance()
        Self.pressGameKeyEventHandler_GameKeyEventHandler_t = PressGameKeyEventHandler_S.getInstance()
        Self.upGameKeyEventHandler_GameKeyEventHandler_t = UpGameKeyEventHandler_S.getInstance()
        Self.downGameKeyEventHandler_GameKeyEventHandler_t = DownGameKeyEventHandler_S.getInstance()
    End Method

    Method jinit_GameKeyEventHandler:GameKeyEventHandler()
        Self.jfields_GameKeyEventHandler()
        Return Self
    End Method
    

    Method removeAllListeners()
        Self.pressGameKeyEventHandler_GameKeyEventHandler_t.removeAllListeners()
        Self.upGameKeyEventHandler_GameKeyEventHandler_t.removeAllListeners()
        Self.downGameKeyEventHandler_GameKeyEventHandler_t.removeAllListeners()
    End Method
    

    Method addListenerForPlayer(eventListenerInterface_l:EventListenerInterface, playerInputId:Int)
        Self.logUtil_t.putF(eventListenerInterface_l.toString(), Self, Self.commonStrings_GameKeyEventHandler_t.ADD_LISTENER)
        Self.pressGameKeyEventHandler_GameKeyEventHandler_t.addListenerSingleThreaded(eventListenerInterface_l)
        Self.upGameKeyEventHandler_GameKeyEventHandler_t.getInstanceForPlayer(playerInputId).addListenerSingleThreaded(eventListenerInterface_l)
        Self.downGameKeyEventHandler_GameKeyEventHandler_t.getInstanceForPlayer(playerInputId).addListenerSingleThreaded(eventListenerInterface_l)
    End Method
    

    Method addListener(eventListenerInterface_l:EventListenerInterface)
        Self.logUtil_t.putF(eventListenerInterface_l.toString(), Self, Self.commonStrings_GameKeyEventHandler_t.ADD_LISTENER)
        Self.pressGameKeyEventHandler_GameKeyEventHandler_t.addListenerSingleThreaded(eventListenerInterface_l)
        Self.upGameKeyEventHandler_GameKeyEventHandler_t.addListenerSingleThreaded(eventListenerInterface_l)
        Self.downGameKeyEventHandler_GameKeyEventHandler_t.addListenerSingleThreaded(eventListenerInterface_l)
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.logUtil_t.putF(eventListenerInterface_l.toString(), Self, Self.commonStrings_GameKeyEventHandler_t.REMOVE_LISTENER)
        Self.pressGameKeyEventHandler_GameKeyEventHandler_t.removeListenerSingleThreaded(eventListenerInterface_l)
        Self.upGameKeyEventHandler_GameKeyEventHandler_t.removeListenerSingleThreaded(eventListenerInterface_l)
        Self.downGameKeyEventHandler_GameKeyEventHandler_t.removeListenerSingleThreaded(eventListenerInterface_l)
    End Method
End Type

Type GameKeyEventHandler_S
    Global jinst:GameKeyEventHandler_S
    Field instance:GameKeyEventHandler

    Function jc:GameKeyEventHandler_S()
        If jinst = Null Then
            jinst = New GameKeyEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameKeyEventHandler.jinit_GameKeyEventHandler()
    End Method
    

    Function getInstance:GameKeyEventHandler()
        Return GameKeyEventHandler_S.jc().instance
    End Function
End Type

