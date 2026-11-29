' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses UpKeyEventHandlerBase LocalPlayerInputIdFactory EventListenerInterface

Type UpKeyEventHandler Extends UpKeyEventHandlerBase
    Field playerInputIdFactory_UpKeyEventHandler:LocalPlayerInputIdFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UpKeyEventHandler()
        Self.playerInputIdFactory_UpKeyEventHandler = LocalPlayerInputIdFactory_S.getInstance()
    End Method
    

    Method getInstanceForDevice:UpKeyEventHandlerBase(deviceId:Int)
        Local playerInputId:Int = Self.playerInputIdFactory_UpKeyEventHandler.getPlayerForDevice(deviceId)
        Return UpKeyEventHandler_S.jc().instanceArray[playerInputId]
    End Method
    

    Method getInstanceForPlayer:UpKeyEventHandlerBase(playerInputId:Int)
        Return UpKeyEventHandler_S.jc().instanceArray[playerInputId]
    End Method
    

    Method jinit_UpKeyEventHandler:UpKeyEventHandler()
        Self.jinit_UpKeyEventHandlerBase()
        Self.jfields_UpKeyEventHandler()
        Return Self
    End Method
    

    Method removeAllListeners()
        Super.removeAllListeners()
        If 1 Then
            Local index:Int = UpKeyEventHandler_S.jc().instanceArray.Length - 1
            #jl1
            While index >= 0
            UpKeyEventHandler_S.jc().instanceArray[index].removeAllListeners()
                index :- 1
            Wend
        End If
    End Method
    

    Method removeListenerSingleThreaded(eventListenerInterface_l:EventListenerInterface)
        Super.removeListenerSingleThreaded(eventListenerInterface_l)
        If 1 Then
            Local index:Int = UpKeyEventHandler_S.jc().instanceArray.Length - 1
            #jl2
            While index >= 0
            UpKeyEventHandler_S.jc().instanceArray[index].removeListenerSingleThreaded(eventListenerInterface_l)
                index :- 1
            Wend
        End If
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Super.removeListener(eventListenerInterface_l)
        If 1 Then
            Local index:Int = UpKeyEventHandler_S.jc().instanceArray.Length - 1
            #jl3
            While index >= 0
            UpKeyEventHandler_S.jc().instanceArray[index].removeListener(eventListenerInterface_l)
                index :- 1
            Wend
        End If
    End Method
End Type

Type UpKeyEventHandler_S
    Global jinst:UpKeyEventHandler_S
    Field instance:UpKeyEventHandler
    Field instanceArray:UpKeyEventHandlerBase[]

    Function jc:UpKeyEventHandler_S()
        If jinst = Null Then
            jinst = New UpKeyEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New UpKeyEventHandler.jinit_UpKeyEventHandler()
        Self.instanceArray = [UpKeyEventHandlerBase(New UpKeyEventHandlerBase.jinit_UpKeyEventHandlerBase()), UpKeyEventHandlerBase(New UpKeyEventHandlerBase.jinit_UpKeyEventHandlerBase()), UpKeyEventHandlerBase(New UpKeyEventHandlerBase.jinit_UpKeyEventHandlerBase()), UpKeyEventHandlerBase(New UpKeyEventHandlerBase.jinit_UpKeyEventHandlerBase()), UpKeyEventHandlerBase(New UpKeyEventHandlerBase.jinit_UpKeyEventHandlerBase()), UpKeyEventHandlerBase(New UpKeyEventHandlerBase.jinit_UpKeyEventHandlerBase())]
    End Method
    

    Function getInstance:UpKeyEventHandler()
        Return UpKeyEventHandler_S.jc().instance
    End Function
End Type

