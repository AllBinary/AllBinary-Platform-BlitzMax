' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses DownKeyEventHandlerBase LocalPlayerInputIdFactory EventListenerInterface

Type DownKeyEventHandler Extends DownKeyEventHandlerBase
    Field playerInputIdFactory_DownKeyEventHandler:LocalPlayerInputIdFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DownKeyEventHandler()
        Self.playerInputIdFactory_DownKeyEventHandler = LocalPlayerInputIdFactory_S.getInstance()
    End Method
    

    Method getInstanceForDevice:DownKeyEventHandlerBase(deviceId:Int)
        Local playerInputId:Int = Self.playerInputIdFactory_DownKeyEventHandler.getPlayerForDevice(deviceId)
        Return DownKeyEventHandler_S.jc().instanceArray[playerInputId]
    End Method
    

    Method getInstanceForPlayer:DownKeyEventHandlerBase(playerInputId:Int)
        Return DownKeyEventHandler_S.jc().instanceArray[playerInputId]
    End Method
    

    Method jinit_DownKeyEventHandler:DownKeyEventHandler()
        Self.jinit_DownKeyEventHandlerBase()
        Self.jfields_DownKeyEventHandler()
        Return Self
    End Method
    

    Method removeAllListeners()
        Super.removeAllListeners()
        If 1 Then
            Local index:Int = DownKeyEventHandler_S.jc().instanceArray.Length - 1
            #jl1
            While index >= 0
            DownKeyEventHandler_S.jc().instanceArray[index].removeAllListeners()
                index :- 1
            Wend
        End If
    End Method
    

    Method removeListenerSingleThreaded(eventListenerInterface_l:EventListenerInterface)
        Super.removeListenerSingleThreaded(eventListenerInterface_l)
        If 1 Then
            Local index:Int = DownKeyEventHandler_S.jc().instanceArray.Length - 1
            #jl2
            While index >= 0
            DownKeyEventHandler_S.jc().instanceArray[index].removeListenerSingleThreaded(eventListenerInterface_l)
                index :- 1
            Wend
        End If
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Super.removeListener(eventListenerInterface_l)
        If 1 Then
            Local index:Int = DownKeyEventHandler_S.jc().instanceArray.Length - 1
            #jl3
            While index >= 0
            DownKeyEventHandler_S.jc().instanceArray[index].removeListener(eventListenerInterface_l)
                index :- 1
            Wend
        End If
    End Method
End Type

Type DownKeyEventHandler_S
    Global jinst:DownKeyEventHandler_S
    Field instance:DownKeyEventHandler
    Field instanceArray:DownKeyEventHandlerBase[]

    Function jc:DownKeyEventHandler_S()
        If jinst = Null Then
            jinst = New DownKeyEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DownKeyEventHandler.jinit_DownKeyEventHandler()
        Self.instanceArray = [DownKeyEventHandlerBase(New DownKeyEventHandlerBase.jinit_DownKeyEventHandlerBase()), DownKeyEventHandlerBase(New DownKeyEventHandlerBase.jinit_DownKeyEventHandlerBase()), DownKeyEventHandlerBase(New DownKeyEventHandlerBase.jinit_DownKeyEventHandlerBase()), DownKeyEventHandlerBase(New DownKeyEventHandlerBase.jinit_DownKeyEventHandlerBase()), DownKeyEventHandlerBase(New DownKeyEventHandlerBase.jinit_DownKeyEventHandlerBase()), DownKeyEventHandlerBase(New DownKeyEventHandlerBase.jinit_DownKeyEventHandlerBase())]
    End Method
    

    Function getInstance:DownKeyEventHandler()
        Return DownKeyEventHandler_S.jc().instance
    End Function
End Type

