' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses BasicEventHandler BasicArrayListD BasicArrayList PlayerGameInput EventListenerInterface GameKeyEvent EventStrings Exception AllBinaryEventObject UpGameKeyEventListenerInterface StringMaker

Type UpGameKeyEventHandlerBase Extends BasicEventHandler
    Field list_UpGameKeyEventHandlerBase_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UpGameKeyEventHandlerBase()
        Self.list_UpGameKeyEventHandlerBase_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_UpGameKeyEventHandlerBase:UpGameKeyEventHandlerBase()
        Self.jinit_BasicEventHandler()
        Self.jfields_UpGameKeyEventHandlerBase()
        Return Self
    End Method
    

    Method addListener(playerGameInput_l:PlayerGameInput)
        If (Not Self.list_UpGameKeyEventHandlerBase_t.contains(playerGameInput_l)) Then
            Self.list_UpGameKeyEventHandlerBase_t.add(playerGameInput_l)
        End If
    End Method
    

    Method removeAllListeners()
        Self.list_UpGameKeyEventHandlerBase_t.clear()
        Super.removeAllListeners()
    End Method
    

    Method removeListenerSingleThreaded(eventListenerInterface_l:EventListenerInterface)
        Self.list_UpGameKeyEventHandlerBase_t.remove(eventListenerInterface_l)
        Super.removeListenerSingleThreaded(eventListenerInterface_l)
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.list_UpGameKeyEventHandlerBase_t.remove(eventListenerInterface_l)
        Super.removeListener(eventListenerInterface_l)
    End Method
    

    Method fireEvent(eventObject:AllBinaryEventObject)
        If 1 Then
            Local index:Int = Self.list_UpGameKeyEventHandlerBase_t.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Try
                Local playerGameInput_l:PlayerGameInput = PlayerGameInput(Self.list_UpGameKeyEventHandlerBase_t.objectArray[index])
                playerGameInput_l.onUpGameKeyEvent(GameKeyEvent(eventObject))
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            Wend
        End If
        Super.fireEvent(eventObject)
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local upGameKeyEventListenerInterface_l:UpGameKeyEventListenerInterface = UpGameKeyEventListenerInterface(eventListenerInterface_l)
        upGameKeyEventListenerInterface_l.onUpGameKeyEvent(GameKeyEvent(eventObject))
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local size:Int = Self.list_UpGameKeyEventHandlerBase_t.size()
        stringBuffer.append(Super.toString())
        stringBuffer.append(UpGameKeyEventHandlerBase_S.jc().TOTAL_LISTENERS)
        stringBuffer.appendint(size)
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Try
                Local eventListenerInterface_l:EventListenerInterface = EventListenerInterface(Self.list_UpGameKeyEventHandlerBase_t.get(index))
                stringBuffer.append(UpGameKeyEventHandlerBase_S.jc().LISTENER_LABEL)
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

Type UpGameKeyEventHandlerBase_S
    Global jinst:UpGameKeyEventHandlerBase_S
    Field TOTAL_LISTENERS:String
    Field LISTENER_LABEL:String

    Function jc:UpGameKeyEventHandlerBase_S()
        If jinst = Null Then
            jinst = New UpGameKeyEventHandlerBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.TOTAL_LISTENERS = " Total PlayerGameInput Listeners: "
        Self.LISTENER_LABEL = " PlayerGameInput Listener: "
    End Method
End Type

