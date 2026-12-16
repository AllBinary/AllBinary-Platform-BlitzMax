' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses BasicEventHandler BasicArrayListD BasicArrayList PlayerGameInput EventListenerInterface GameKeyEvent EventStrings Exception AllBinaryEventObject PressGameKeyEventListenerInterface

Type PressGameKeyEventHandler Extends BasicEventHandler
    Field list_PressGameKeyEventHandler_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PressGameKeyEventHandler()
        Self.list_PressGameKeyEventHandler_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_PressGameKeyEventHandler:PressGameKeyEventHandler()
        Self.jinit_BasicEventHandler()
        Self.jfields_PressGameKeyEventHandler()
        Return Self
    End Method
    

    Method addListener(playerGameInput_l:PlayerGameInput)
        If (Not Self.list_PressGameKeyEventHandler_t.contains(playerGameInput_l)) Then
            Self.list_PressGameKeyEventHandler_t.add(playerGameInput_l)
        End If
    End Method
    

    Method removeAllListeners()
        Self.list_PressGameKeyEventHandler_t.clear()
        Super.removeAllListeners()
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.list_PressGameKeyEventHandler_t.remove(eventListenerInterface_l)
        Super.removeListener(eventListenerInterface_l)
    End Method
    

    Method fireEvent(eventObject:AllBinaryEventObject)
        If 1 Then
            Local index:Int = Self.list_PressGameKeyEventHandler_t.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Try
                Local playerGameInput_l:PlayerGameInput = PlayerGameInput(Self.list_PressGameKeyEventHandler_t.objectArray[index])
                playerGameInput_l.onPressGameKeyEvent(GameKeyEvent(eventObject))
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            Wend
        End If
        Super.fireEvent(eventObject)
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local pressGameKeyEventListenerInterface_l:PressGameKeyEventListenerInterface = (PressGameKeyEventListenerInterface(eventListenerInterface_l))
        pressGameKeyEventListenerInterface_l.onPressGameKeyEvent(GameKeyEvent(eventObject))
    End Method
End Type

Type PressGameKeyEventHandler_S
    Global jinst:PressGameKeyEventHandler_S
    Field instance:PressGameKeyEventHandler

    Function jc:PressGameKeyEventHandler_S()
        If jinst = Null Then
            jinst = New PressGameKeyEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PressGameKeyEventHandler.jinit_PressGameKeyEventHandler()
    End Method
    

    Function getInstance:PressGameKeyEventHandler()
        Return PressGameKeyEventHandler_S.jc().instance
    End Function
End Type

