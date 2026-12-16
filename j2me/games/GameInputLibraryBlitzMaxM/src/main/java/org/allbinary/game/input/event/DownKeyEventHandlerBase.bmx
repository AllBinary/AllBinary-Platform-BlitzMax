' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses BasicEventHandler BasicArrayListD BasicArrayList PlayerGameInput EventListenerInterface EventStrings Exception JInteger GameKeyEvent DownKeyEventListenerInterface StringMaker

Type DownKeyEventHandlerBase Extends BasicEventHandler
    Field list_DownKeyEventHandlerBase_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DownKeyEventHandlerBase()
        Self.list_DownKeyEventHandlerBase_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_DownKeyEventHandlerBase:DownKeyEventHandlerBase()
        Self.jinit_BasicEventHandler()
        Self.jfields_DownKeyEventHandlerBase()
        Return Self
    End Method
    

    Method addListener(playerGameInput_l:PlayerGameInput)
        If (Not Self.list_DownKeyEventHandlerBase_t.contains(playerGameInput_l)) Then
            Self.list_DownKeyEventHandlerBase_t.add(playerGameInput_l)
        End If
    End Method
    

    Method removeAllListeners()
        Self.list_DownKeyEventHandlerBase_t.clear()
        Super.removeAllListeners()
    End Method
    

    Method removeListenerSingleThreaded(eventListenerInterface_l:EventListenerInterface)
        Self.list_DownKeyEventHandlerBase_t.remove(eventListenerInterface_l)
        Super.removeListenerSingleThreaded(eventListenerInterface_l)
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.list_DownKeyEventHandlerBase_t.remove(eventListenerInterface_l)
        Super.removeListener(eventListenerInterface_l)
    End Method
    

    Method fireEventI(eventObject:JInteger)
        If 1 Then
            Local index:Int = Self.list_DownKeyEventHandlerBase_t.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Try
                Local playerGameInput_l:PlayerGameInput = PlayerGameInput(Self.list_DownKeyEventHandlerBase_t.objectArray[index])
                playerGameInput_l.onDownKey(eventObject)
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            Wend
        End If
        Local index:Int = 0
        Local eventListenerInterface_l:EventListenerInterface
        #jl2
        While index < Self.eventListenerInterfaceList.size()
            Try
                eventListenerInterface_l = EventListenerInterface(Self.eventListenerInterfaceList.get(index))
                Self.processI(eventObject, eventListenerInterface_l)
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            index :+ 1
        Wend
    End Method
    

    Method fireEventForGameKeyEvent(eventObject:GameKeyEvent)
        Local size:Int = Self.list_DownKeyEventHandlerBase_t.size()
        If 1 Then
            Local index:Int = size
            #jl3
            While JR.preAddI(index, -1) >= 0
            Try
                Local playerGameInput_l:PlayerGameInput = PlayerGameInput(Self.list_DownKeyEventHandlerBase_t.objectArray[index])
                playerGameInput_l.onDownKeyEvent(eventObject)
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            Wend
        End If
        Local index:Int = 0
        Local eventListenerInterface_l:EventListenerInterface
        #jl4
        While index < Self.eventListenerInterfaceList.size()
            Try
                eventListenerInterface_l = EventListenerInterface(Self.eventListenerInterfaceList.get(index))
                Self.processEvent(eventObject, eventListenerInterface_l)
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            index :+ 1
        Wend
    End Method
    

    Method processI(eventObject:JInteger, eventListenerInterface_l:EventListenerInterface)
        Local downKeyEventListenerInterface_l:DownKeyEventListenerInterface = DownKeyEventListenerInterface(eventListenerInterface_l)
        downKeyEventListenerInterface_l.onDownKey(eventObject)
    End Method
    

    Method processEvent(eventObject:GameKeyEvent, eventListenerInterface_l:EventListenerInterface)
        Local downKeyEventListenerInterface_l:DownKeyEventListenerInterface = DownKeyEventListenerInterface(eventListenerInterface_l)
        downKeyEventListenerInterface_l.onDownKeyEvent(eventObject)
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Super.toString())
        stringBuffer.append(DownKeyEventHandlerBase_S.jc().TOTAL_LISTENERS)
        stringBuffer.appendint(Self.list_DownKeyEventHandlerBase_t.size())
        Local eventListenerInterface_l:EventListenerInterface
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < Self.list_DownKeyEventHandlerBase_t.size()
            Try
                eventListenerInterface_l = EventListenerInterface(Self.list_DownKeyEventHandlerBase_t.get(index))
                stringBuffer.append(DownKeyEventHandlerBase_S.jc().LISTENER_LABEL)
                stringBuffer.append(eventListenerInterface_l.toString())
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.TOSTRING, e)
            End Try
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Method
End Type

Type DownKeyEventHandlerBase_S
    Global jinst:DownKeyEventHandlerBase_S
    Field TOTAL_LISTENERS:String
    Field LISTENER_LABEL:String

    Function jc:DownKeyEventHandlerBase_S()
        If jinst = Null Then
            jinst = New DownKeyEventHandlerBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.TOTAL_LISTENERS = " Total PlayerGameInput Listeners: "
        Self.LISTENER_LABEL = " PlayerGameInput Listener: "
    End Method
End Type

