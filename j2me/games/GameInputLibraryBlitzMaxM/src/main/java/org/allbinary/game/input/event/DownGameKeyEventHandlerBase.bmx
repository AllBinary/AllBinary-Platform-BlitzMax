' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses BasicEventHandler BasicArrayListD BasicArrayList PlayerGameInput EventListenerInterface GameKeyEvent EventStrings Exception AllBinaryEventObject DownGameKeyEventListenerInterface StringMaker

Type DownGameKeyEventHandlerBase Extends BasicEventHandler
    Field list_DownGameKeyEventHandlerBase:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DownGameKeyEventHandlerBase()
        Self.list_DownGameKeyEventHandlerBase = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_DownGameKeyEventHandlerBase:DownGameKeyEventHandlerBase()
        Self.jinit_BasicEventHandler()
        Self.jfields_DownGameKeyEventHandlerBase()
        Return Self
    End Method
    

    Method addListener(playerGameInput_l:PlayerGameInput)
        If (Not Self.list_DownGameKeyEventHandlerBase.contains(playerGameInput_l)) Then
            Self.list_DownGameKeyEventHandlerBase.add(playerGameInput_l)
        End If
    End Method
    

    Method removeAllListeners()
        Self.list_DownGameKeyEventHandlerBase.clear()
        Super.removeAllListeners()
    End Method
    

    Method removeListenerSingleThreaded(eventListenerInterface_l:EventListenerInterface)
        Self.list_DownGameKeyEventHandlerBase.remove(eventListenerInterface_l)
        Super.removeListenerSingleThreaded(eventListenerInterface_l)
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.list_DownGameKeyEventHandlerBase.remove(eventListenerInterface_l)
        Super.removeListener(eventListenerInterface_l)
    End Method
    

    Method fireEvent(eventObject:AllBinaryEventObject)
        If 1 Then
            Local index:Int = Self.list_DownGameKeyEventHandlerBase.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Try
                Local playerGameInput_l:PlayerGameInput = PlayerGameInput(Self.list_DownGameKeyEventHandlerBase.objectArray[index])
                playerGameInput_l.onDownGameKeyEvent(GameKeyEvent(eventObject))
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            Wend
        End If
        Super.fireEvent(eventObject)
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local downGameKeyEventListenerInterface_l:DownGameKeyEventListenerInterface = DownGameKeyEventListenerInterface(eventListenerInterface_l)
        downGameKeyEventListenerInterface_l.onDownGameKeyEvent(GameKeyEvent(eventObject))
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Super.toString())
        stringBuffer.append(DownGameKeyEventHandlerBase_S.jc().TOTAL_LISTENERS)
        stringBuffer.appendint(Self.list_DownGameKeyEventHandlerBase.size())
        Local eventListenerInterface_l:EventListenerInterface
        Local size:Int = Self.list_DownGameKeyEventHandlerBase.size()
        Local index:Int = 0
        #jl2
        While index < size
            Try
                eventListenerInterface_l = EventListenerInterface(Self.list_DownGameKeyEventHandlerBase.get(index))
                stringBuffer.append(DownGameKeyEventHandlerBase_S.jc().LISTENER_LABEL)
                stringBuffer.append(eventListenerInterface_l.toString())
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.TOSTRING, e)
            End Try
            index :+ 1
        Wend
        Return stringBuffer.toString()
    End Method
End Type

Type DownGameKeyEventHandlerBase_S
    Global jinst:DownGameKeyEventHandlerBase_S
    Field TOTAL_LISTENERS:String
    Field LISTENER_LABEL:String

    Function jc:DownGameKeyEventHandlerBase_S()
        If jinst = Null Then
            jinst = New DownGameKeyEventHandlerBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.TOTAL_LISTENERS = " Total PlayerGameInput Listeners: "
        Self.LISTENER_LABEL = " PlayerGameInput Listener: "
    End Method
End Type

