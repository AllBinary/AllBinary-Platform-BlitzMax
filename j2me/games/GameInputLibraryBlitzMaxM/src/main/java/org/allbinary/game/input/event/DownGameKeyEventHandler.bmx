' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses DownGameKeyEventHandlerBase LocalPlayerInputIdFactory EventListenerInterface

Type DownGameKeyEventHandler Extends DownGameKeyEventHandlerBase
    Field playerInputIdFactory_DownGameKeyEventHandler:LocalPlayerInputIdFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DownGameKeyEventHandler()
        Self.playerInputIdFactory_DownGameKeyEventHandler = LocalPlayerInputIdFactory_S.getInstance()
    End Method
    

    Method getInstanceForDevice:DownGameKeyEventHandlerBase(deviceId:Int)
        Local playerInputId:Int = Self.playerInputIdFactory_DownGameKeyEventHandler.getPlayerForDevice(deviceId)
        Return DownGameKeyEventHandler_S.jc().instanceArray[playerInputId]
    End Method
    

    Method getInstanceForPlayer:DownGameKeyEventHandlerBase(playerInputId:Int)
        Return DownGameKeyEventHandler_S.jc().instanceArray[playerInputId]
    End Method
    

    Method jinit_DownGameKeyEventHandler:DownGameKeyEventHandler()
        Self.jinit_DownGameKeyEventHandlerBase()
        Self.jfields_DownGameKeyEventHandler()
        Return Self
    End Method
    

    Method removeAllListeners()
        Super.removeAllListeners()
        If 1 Then
            Local index:Int = DownGameKeyEventHandler_S.jc().instanceArray.Length - 1
            #jl1
            While index >= 0
            DownGameKeyEventHandler_S.jc().instanceArray[index].removeAllListeners()
                index :- 1
            Wend
        End If
    End Method
    

    Method removeListenerSingleThreaded(eventListenerInterface_l:EventListenerInterface)
        Super.removeListenerSingleThreaded(eventListenerInterface_l)
        If 1 Then
            Local index:Int = DownGameKeyEventHandler_S.jc().instanceArray.Length - 1
            #jl2
            While index >= 0
            DownGameKeyEventHandler_S.jc().instanceArray[index].removeListenerSingleThreaded(eventListenerInterface_l)
                index :- 1
            Wend
        End If
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Super.removeListener(eventListenerInterface_l)
        If 1 Then
            Local index:Int = DownGameKeyEventHandler_S.jc().instanceArray.Length - 1
            #jl3
            While index >= 0
            DownGameKeyEventHandler_S.jc().instanceArray[index].removeListener(eventListenerInterface_l)
                index :- 1
            Wend
        End If
    End Method
End Type

Type DownGameKeyEventHandler_S
    Global jinst:DownGameKeyEventHandler_S
    Field instance:DownGameKeyEventHandler
    Field instanceArray:DownGameKeyEventHandlerBase[]

    Function jc:DownGameKeyEventHandler_S()
        If jinst = Null Then
            jinst = New DownGameKeyEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DownGameKeyEventHandler.jinit_DownGameKeyEventHandler()
        Self.instanceArray = [DownGameKeyEventHandlerBase(New DownGameKeyEventHandlerBase.jinit_DownGameKeyEventHandlerBase()), DownGameKeyEventHandlerBase(New DownGameKeyEventHandlerBase.jinit_DownGameKeyEventHandlerBase()), DownGameKeyEventHandlerBase(New DownGameKeyEventHandlerBase.jinit_DownGameKeyEventHandlerBase()), DownGameKeyEventHandlerBase(New DownGameKeyEventHandlerBase.jinit_DownGameKeyEventHandlerBase()), DownGameKeyEventHandlerBase(New DownGameKeyEventHandlerBase.jinit_DownGameKeyEventHandlerBase()), DownGameKeyEventHandlerBase(New DownGameKeyEventHandlerBase.jinit_DownGameKeyEventHandlerBase())]
    End Method
    

    Function getInstance:DownGameKeyEventHandler()
        Return DownGameKeyEventHandler_S.jc().instance
    End Function
End Type

