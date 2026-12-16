' Generated Code Do Not Modify
' package org.allbinary.logic.util.event.handler
' juses BasicEventHandlerInterface LogUtil BasicArrayList BasicArrayListD StringMaker EventListenerInterface StringUtil CommonStrings Exception EventStrings AllBinaryEventObject

Type BasicEventHandler Extends JObject Implements BasicEventHandlerInterface
    Field logUtil_t:LogUtil
    Field eventListenerInterfaceList_BasicEventHandler:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicEventHandler()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasicEventHandler:BasicEventHandler()
        Self.jfields_BasicEventHandler()
        Self.eventListenerInterfaceList_BasicEventHandler = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local LISTENER:String = " Listener: "
        stringBuffer.append("Total Listeners: ")
        stringBuffer.appendint(Self.eventListenerInterfaceList_BasicEventHandler.size())
        Local eventListenerInterface_l:EventListenerInterface
        Local index:Int = 0
        #jl1
        While index < Self.eventListenerInterfaceList_BasicEventHandler.size()
            Try
                eventListenerInterface_l = EventListenerInterface(Self.eventListenerInterfaceList_BasicEventHandler.objectArray[index])
                stringBuffer.append(LISTENER)
                stringBuffer.append(StringUtil_S.getInstance().toString(eventListenerInterface_l))
            Catch e:Exception
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.TOSTRING, e)
            End Try
            index :+ 1
        Wend
        Return stringBuffer.toString()
    End Method
    

    Method removeAllListeners()
        Self.eventListenerInterfaceList_BasicEventHandler = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method addListenerSingleThreaded(eventListenerInterface_l:EventListenerInterface)
        If (Not Self.eventListenerInterfaceList_BasicEventHandler.contains(eventListenerInterface_l)) Then
            Self.eventListenerInterfaceList_BasicEventHandler.add(eventListenerInterface_l)
        End If
    End Method
    

    Method addListenerInterface(eventListenerInterface_l:EventListenerInterface)
        If (Not Self.eventListenerInterfaceList_BasicEventHandler.contains(eventListenerInterface_l)) Then
            Self.eventListenerInterfaceList_BasicEventHandler.add(eventListenerInterface_l)
        End If
    End Method
    

    Method removeListenerSingleThreaded(eventListenerInterface_l:EventListenerInterface)
        Self.eventListenerInterfaceList_BasicEventHandler.remove(eventListenerInterface_l)
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.eventListenerInterfaceList_BasicEventHandler.remove(eventListenerInterface_l)
    End Method
    

    Method fireEvent(eventObject:AllBinaryEventObject)
        Local index:Int = 0
        Local eventListenerInterface_l:EventListenerInterface
        #jl2
        While index < Self.eventListenerInterfaceList_BasicEventHandler.size()
            Try
                eventListenerInterface_l = EventListenerInterface(Self.eventListenerInterfaceList_BasicEventHandler.objectArray[index])
                Self.process(eventObject, eventListenerInterface_l)
            Catch e:Exception
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            index :+ 1
        Wend
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        eventListenerInterface_l.onEvent(eventObject)
    End Method
    

    Method getEventListenerInterfaceListP:BasicArrayList()
        Return Self.eventListenerInterfaceList_BasicEventHandler
    End Method
End Type

Type BasicEventHandler_S
    Global jinst:BasicEventHandler_S
    Field PERFORMANCE_MESSAGE:String

    Function jc:BasicEventHandler_S()
        If jinst = Null Then
            jinst = New BasicEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.PERFORMANCE_MESSAGE = "Use Custom onEvent Methods for needed optimization"
    End Method
End Type

