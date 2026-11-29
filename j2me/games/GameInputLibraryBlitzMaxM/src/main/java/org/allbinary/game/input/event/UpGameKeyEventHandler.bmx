' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses UpGameKeyEventHandlerBase LocalPlayerInputIdFactory EventListenerInterface

Type UpGameKeyEventHandler Extends UpGameKeyEventHandlerBase
    Field playerInputIdFactory_UpGameKeyEventHandler:LocalPlayerInputIdFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UpGameKeyEventHandler()
        Self.playerInputIdFactory_UpGameKeyEventHandler = LocalPlayerInputIdFactory_S.getInstance()
    End Method
    

    Method getInstanceForDevice:UpGameKeyEventHandlerBase(deviceId:Int)
        Local playerInputId:Int = Self.playerInputIdFactory_UpGameKeyEventHandler.getPlayerForDevice(deviceId)
        Return UpGameKeyEventHandler_S.jc().instanceArray[playerInputId]
    End Method
    

    Method getInstanceForPlayer:UpGameKeyEventHandlerBase(playerInputId:Int)
        Return UpGameKeyEventHandler_S.jc().instanceArray[playerInputId]
    End Method
    

    Method jinit_UpGameKeyEventHandler:UpGameKeyEventHandler()
        Self.jinit_UpGameKeyEventHandlerBase()
        Self.jfields_UpGameKeyEventHandler()
        Return Self
    End Method
    

    Method removeAllListeners()
        Super.removeAllListeners()
        If 1 Then
            Local index:Int = UpGameKeyEventHandler_S.jc().instanceArray.Length - 1
            #jl1
            While index >= 0
            UpGameKeyEventHandler_S.jc().instanceArray[index].removeAllListeners()
                index :- 1
            Wend
        End If
    End Method
    

    Method removeListenerSingleThreaded(eventListenerInterface_l:EventListenerInterface)
        Super.removeListenerSingleThreaded(eventListenerInterface_l)
        If 1 Then
            Local index:Int = UpGameKeyEventHandler_S.jc().instanceArray.Length - 1
            #jl2
            While index >= 0
            UpGameKeyEventHandler_S.jc().instanceArray[index].removeListenerSingleThreaded(eventListenerInterface_l)
                index :- 1
            Wend
        End If
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Super.removeListener(eventListenerInterface_l)
        If 1 Then
            Local index:Int = UpGameKeyEventHandler_S.jc().instanceArray.Length - 1
            #jl3
            While index >= 0
            UpGameKeyEventHandler_S.jc().instanceArray[index].removeListener(eventListenerInterface_l)
                index :- 1
            Wend
        End If
    End Method
End Type

Type UpGameKeyEventHandler_S
    Global jinst:UpGameKeyEventHandler_S
    Field instance:UpGameKeyEventHandler
    Field instanceArray:UpGameKeyEventHandlerBase[]

    Function jc:UpGameKeyEventHandler_S()
        If jinst = Null Then
            jinst = New UpGameKeyEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New UpGameKeyEventHandler.jinit_UpGameKeyEventHandler()
        Self.instanceArray = [UpGameKeyEventHandlerBase(New UpGameKeyEventHandlerBase.jinit_UpGameKeyEventHandlerBase()), UpGameKeyEventHandlerBase(New UpGameKeyEventHandlerBase.jinit_UpGameKeyEventHandlerBase()), UpGameKeyEventHandlerBase(New UpGameKeyEventHandlerBase.jinit_UpGameKeyEventHandlerBase()), UpGameKeyEventHandlerBase(New UpGameKeyEventHandlerBase.jinit_UpGameKeyEventHandlerBase()), UpGameKeyEventHandlerBase(New UpGameKeyEventHandlerBase.jinit_UpGameKeyEventHandlerBase()), UpGameKeyEventHandlerBase(New UpGameKeyEventHandlerBase.jinit_UpGameKeyEventHandlerBase())]
    End Method
    

    Function getInstance:UpGameKeyEventHandler()
        Return UpGameKeyEventHandler_S.jc().instance
    End Function
End Type

