' Generated Code Do Not Modify
' package org.allbinary.logic.util.event.handler
' juses BasicEventHandlerInterface LogUtil CommonStrings EventStrings BasicArrayList BasicArrayListD EventListenerInterface Exception AllBinaryEventObject StringMaker

Type BasicEventHandler Extends JObject Implements BasicEventHandlerInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field eventStrings_BasicEventHandler_t:EventStrings
    Field eventListenerInterfaceList:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicEventHandler()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.eventStrings_BasicEventHandler_t = EventStrings_S.getInstance()
    End Method
    

    Method jinit_BasicEventHandler:BasicEventHandler()
        Self.jfields_BasicEventHandler()
        Self.eventListenerInterfaceList = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method removeAllListeners()
        Self.eventListenerInterfaceList = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method addListeners(vector:BasicArrayList)
        Local eventListenerInterface_l:EventListenerInterface
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            eventListenerInterface_l = EventListenerInterface(vector.get(index))
            Self.addListenerInterface(eventListenerInterface_l)
                index :+ 1
            Wend
        End If
    End Method
    

    Method removeListeners(vector:BasicArrayList)
        Local eventListenerInterface_l:EventListenerInterface
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            eventListenerInterface_l = EventListenerInterface(vector.get(index))
            Self.removeListener(eventListenerInterface_l)
                index :+ 1
            Wend
        End If
    End Method
    

    Method addListenerSingleThreaded(eventListenerInterface_l:EventListenerInterface)
        If (Not Self.eventListenerInterfaceList.contains(eventListenerInterface_l)) Then
            Self.eventListenerInterfaceList.add(eventListenerInterface_l)
        End If
    End Method
    

    Method addListenerInterface(eventListenerInterface_l:EventListenerInterface)
        If (Not Self.eventListenerInterfaceList.contains(eventListenerInterface_l)) Then
            Self.eventListenerInterfaceList.add(eventListenerInterface_l)
        End If
    End Method
    

    Method removeListenerSingleThreaded(eventListenerInterface_l:EventListenerInterface)
        Self.eventListenerInterfaceList.remove(eventListenerInterface_l)
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.eventListenerInterfaceList.remove(eventListenerInterface_l)
    End Method
    

    Method fireEvent(eventObject:AllBinaryEventObject)
        Local eventListenerInterface_l:EventListenerInterface
        Local index:Int = 0
        #jl3
        While index < Self.eventListenerInterfaceList.size()
            Try
                eventListenerInterface_l = EventListenerInterface(Self.eventListenerInterfaceList.get(index))
                Self.process(eventObject, eventListenerInterface_l)
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.eventStrings_BasicEventHandler_t.FIRE_EVENT, e)
            End Try
            index :+ 1
        Wend
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        eventListenerInterface_l.onEvent(eventObject)
    End Method
    

    Method getEventListenerInterfaceListP:BasicArrayList()
        Return Self.eventListenerInterfaceList
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.eventStrings_BasicEventHandler_t.TOTAL_LISTENERS)
        stringBuffer.appendint(Self.eventListenerInterfaceList.size())
        Local eventListenerInterface_l:EventListenerInterface
        Local index:Int = 0
        #jl4
        While index < Self.eventListenerInterfaceList.size()
            Try
                eventListenerInterface_l = EventListenerInterface(Self.eventListenerInterfaceList.get(index))
                stringBuffer.append(Self.eventStrings_BasicEventHandler_t.LISTENER_LABEL)
                stringBuffer.append(eventListenerInterface_l.toString())
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.TOSTRING, e)
            End Try
            index :+ 1
        Wend
        Return stringBuffer.toString()
    End Method
End Type

Type BasicEventHandler_S
    Global jinst:BasicEventHandler_S

    Function jc:BasicEventHandler_S()
        If jinst = Null Then
            jinst = New BasicEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

