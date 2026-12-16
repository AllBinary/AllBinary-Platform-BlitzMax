' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses BasicEventHandler BasicArrayListD BasicArrayList AllBinaryGameLayer EventListenerInterface EventStrings Exception

Type GeographicMapEventHandler Extends BasicEventHandler
    Field list_GeographicMapEventHandler_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeographicMapEventHandler()
        Self.list_GeographicMapEventHandler_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_GeographicMapEventHandler:GeographicMapEventHandler()
        Self.jinit_BasicEventHandler()
        Self.jfields_GeographicMapEventHandler()
        Return Self
    End Method
    

    Method addListener(gameLayer:AllBinaryGameLayer)
        If (Not Self.list_GeographicMapEventHandler_t.contains(gameLayer)) Then
            Self.list_GeographicMapEventHandler_t.add(gameLayer)
        End If
    End Method
    

    Method removeAllListeners()
        Self.list_GeographicMapEventHandler_t.clear()
        Super.removeAllListeners()
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.list_GeographicMapEventHandler_t.remove(eventListenerInterface_l)
        Super.removeListener(eventListenerInterface_l)
    End Method
    

    Method fireEvent_a0()
        If 1 Then
            Local index:Int = Self.list_GeographicMapEventHandler_t.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Try
                Local gameLayer:AllBinaryGameLayer = AllBinaryGameLayer(Self.list_GeographicMapEventHandler_t.get(index))
                gameLayer.move_a0()
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            Wend
        End If
    End Method
End Type

Type GeographicMapEventHandler_S
    Global jinst:GeographicMapEventHandler_S
    Field instance:GeographicMapEventHandler

    Function jc:GeographicMapEventHandler_S()
        If jinst = Null Then
            jinst = New GeographicMapEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GeographicMapEventHandler.jinit_GeographicMapEventHandler()
    End Method
    

    Function getInstance:GeographicMapEventHandler()
        Return GeographicMapEventHandler_S.jc().instance
    End Function
End Type

