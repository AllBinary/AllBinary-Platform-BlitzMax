' Generated Code Do Not Modify
' package org.allbinary.game.combat.destroy.event
' juses BasicEventHandler BasicArrayListD BasicArrayList CollidableDestroyableDamageableLayer EventListenerInterface DestroyedEvent EventStrings Exception AllBinaryEventObject DestroyedEventListenerInterface

Type DestroyedEventHandler Extends BasicEventHandler
    Field list_DestroyedEventHandler_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DestroyedEventHandler()
        Self.list_DestroyedEventHandler_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_DestroyedEventHandler:DestroyedEventHandler()
        Self.jinit_BasicEventHandler()
        Self.jfields_DestroyedEventHandler()
        Return Self
    End Method
    

    Method addListener(collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer)
        If (Not Self.list_DestroyedEventHandler_t.contains(collidableDestroyableDamageableLayer_l)) Then
            Self.list_DestroyedEventHandler_t.add(collidableDestroyableDamageableLayer_l)
        End If
    End Method
    

    Method removeAllListeners()
        Self.list_DestroyedEventHandler_t.clear()
        Super.removeAllListeners()
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.list_DestroyedEventHandler_t.remove(eventListenerInterface_l)
        Super.removeListener(eventListenerInterface_l)
    End Method
    

    Method fireEvent(eventObject:AllBinaryEventObject)
        If 1 Then
            Local index:Int = Self.list_DestroyedEventHandler_t.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Try
                Local collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(Self.list_DestroyedEventHandler_t.objectArray[index])
                collidableDestroyableDamageableLayer_l.onDestroyed(DestroyedEvent(eventObject))
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            Wend
        End If
        Super.fireEvent(eventObject)
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local destroyedEventListenerInterface_l:DestroyedEventListenerInterface = DestroyedEventListenerInterface(eventListenerInterface_l)
        destroyedEventListenerInterface_l.onDestroyed(DestroyedEvent(eventObject))
    End Method
End Type

Type DestroyedEventHandler_S
    Global jinst:DestroyedEventHandler_S
    Field instance:DestroyedEventHandler

    Function jc:DestroyedEventHandler_S()
        If jinst = Null Then
            jinst = New DestroyedEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DestroyedEventHandler.jinit_DestroyedEventHandler()
    End Method
    

    Function getInstance:DestroyedEventHandler()
        Return DestroyedEventHandler_S.jc().instance
    End Function
End Type

