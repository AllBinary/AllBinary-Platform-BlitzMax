' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses LogUtil BasicArrayList BasicArrayListD RawKeyEventListener CommonStrings EventStrings Exception StringMaker

Type RawKeyEventHandler Extends JObject
    Field logUtil_t:LogUtil
    Field eventListenerInterfaceList:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RawKeyEventHandler()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_RawKeyEventHandler:RawKeyEventHandler()
        Self.jfields_RawKeyEventHandler()
        Self.eventListenerInterfaceList = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method removeAllListeners()
        Self.eventListenerInterfaceList = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method addListeners(vector:BasicArrayList)
        Local eventListenerInterface:RawKeyEventListener
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            eventListenerInterface = RawKeyEventListener(vector.get(index))
            Self.addListener(eventListenerInterface)
                index :+ 1
            Wend
        End If
    End Method
    

    Method addListenerSingleThreaded(eventListenerInterface:RawKeyEventListener)
        If (Not Self.eventListenerInterfaceList.contains(eventListenerInterface)) Then
            Self.eventListenerInterfaceList.add(eventListenerInterface)
        End If
    End Method
    

    Method addListener(eventListenerInterface:RawKeyEventListener)
        If (Not Self.eventListenerInterfaceList.contains(eventListenerInterface)) Then
            Self.eventListenerInterfaceList.add(eventListenerInterface)
        End If
    End Method
    

    Method removeListenerSingleThreaded(eventListenerInterface:RawKeyEventListener)
        Self.eventListenerInterfaceList.remove(eventListenerInterface)
    End Method
    

    Method removeListener(eventListenerInterface:RawKeyEventListener)
        Self.eventListenerInterfaceList.remove(eventListenerInterface)
    End Method
    

    Method fireEvent(keyCode:Int, deviceId:Int, repeated:Int)
        Local eventListenerInterface:RawKeyEventListener
        Local index:Int = 0
        #jl2
        While index < Self.eventListenerInterfaceList.size()
            Try
                eventListenerInterface = RawKeyEventListener(Self.eventListenerInterfaceList.get(index))
                Self.process(keyCode, deviceId, repeated, eventListenerInterface)
            Catch e:Exception
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            index :+ 1
        Wend
    End Method
    

    Method process(keyCode:Int, deviceId:Int, repeated:Int, eventListenerInterface:RawKeyEventListener)
        eventListenerInterface.onEventRaw(keyCode, deviceId, repeated)
    End Method
    

    Method getEventListenerInterfaceListP:BasicArrayList()
        Return Self.eventListenerInterfaceList
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(RawKeyEventHandler_S.jc().TOTAL_LISTENERS)
        stringBuffer.appendint(Self.eventListenerInterfaceList.size())
        Local eventListenerInterface:RawKeyEventListener
        Local index:Int = 0
        #jl3
        While index < Self.eventListenerInterfaceList.size()
            Try
                eventListenerInterface = RawKeyEventListener(Self.eventListenerInterfaceList.get(index))
                stringBuffer.append(RawKeyEventHandler_S.jc().LISTENER_LABEL)
                stringBuffer.append(eventListenerInterface.toString())
            Catch e:Exception
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.TOSTRING, e)
            End Try
            index :+ 1
        Wend
        Return stringBuffer.toString()
    End Method
End Type

Type RawKeyEventHandler_S
    Global jinst:RawKeyEventHandler_S
    Field instance:RawKeyEventHandler
    Field TOTAL_LISTENERS:String
    Field LISTENER_LABEL:String

    Function jc:RawKeyEventHandler_S()
        If jinst = Null Then
            jinst = New RawKeyEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New RawKeyEventHandler.jinit_RawKeyEventHandler()
        Self.TOTAL_LISTENERS = "Total Listeners: "
        Self.LISTENER_LABEL = " Listener: "
    End Method
    

    Function getInstance:RawKeyEventHandler()
        Return RawKeyEventHandler_S.jc().instance
    End Function
End Type

