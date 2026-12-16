' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses BasicEventHandler BasicArrayListD BasicArrayList PlayerGameInput EventListenerInterface EventStrings Exception JInteger UpKeyEventListenerInterface StringMaker

Type UpKeyEventHandlerBase Extends BasicEventHandler
    Field list_UpKeyEventHandlerBase_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UpKeyEventHandlerBase()
        Self.list_UpKeyEventHandlerBase_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_UpKeyEventHandlerBase:UpKeyEventHandlerBase()
        Self.jinit_BasicEventHandler()
        Self.jfields_UpKeyEventHandlerBase()
        Return Self
    End Method
    

    Method addListener(playerGameInput_l:PlayerGameInput)
        If (Not Self.list_UpKeyEventHandlerBase_t.contains(playerGameInput_l)) Then
            Self.list_UpKeyEventHandlerBase_t.add(playerGameInput_l)
        End If
    End Method
    

    Method removeAllListeners()
        Self.list_UpKeyEventHandlerBase_t.clear()
        Super.removeAllListeners()
    End Method
    

    Method removeListenerSingleThreaded(eventListenerInterface_l:EventListenerInterface)
        Self.list_UpKeyEventHandlerBase_t.remove(eventListenerInterface_l)
        Super.removeListenerSingleThreaded(eventListenerInterface_l)
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.list_UpKeyEventHandlerBase_t.remove(eventListenerInterface_l)
        Super.removeListener(eventListenerInterface_l)
    End Method
    

    Method fireEventForInteger(eventObject:JInteger)
        If 1 Then
            Local index:Int = Self.list_UpKeyEventHandlerBase_t.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Try
                Local playerGameInput_l:PlayerGameInput = PlayerGameInput(Self.list_UpKeyEventHandlerBase_t.objectArray[index])
                playerGameInput_l.onUpKeyEvent(eventObject)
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
                Self.processForInteger(eventObject, eventListenerInterface_l)
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            index :+ 1
        Wend
    End Method
    

    Method processForInteger(eventObject:JInteger, eventListenerInterface_l:EventListenerInterface)
        Local upKeyEventListenerInterface_l:UpKeyEventListenerInterface = UpKeyEventListenerInterface(eventListenerInterface_l)
        upKeyEventListenerInterface_l.onUpKeyEvent(eventObject)
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Super.toString())
        stringBuffer.append(UpKeyEventHandlerBase_S.jc().TOTAL_LISTENERS)
        stringBuffer.appendint(Self.list_UpKeyEventHandlerBase_t.size())
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < Self.list_UpKeyEventHandlerBase_t.size()
            Try
                Local eventListenerInterface_l:EventListenerInterface = EventListenerInterface(Self.list_UpKeyEventHandlerBase_t.get(index))
                stringBuffer.append(UpKeyEventHandlerBase_S.jc().LISTENER_LABEL)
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

Type UpKeyEventHandlerBase_S
    Global jinst:UpKeyEventHandlerBase_S
    Field TOTAL_LISTENERS:String
    Field LISTENER_LABEL:String

    Function jc:UpKeyEventHandlerBase_S()
        If jinst = Null Then
            jinst = New UpKeyEventHandlerBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.TOTAL_LISTENERS = " Total PlayerGameInput Listeners: "
        Self.LISTENER_LABEL = " PlayerGameInput Listener: "
    End Method
End Type

