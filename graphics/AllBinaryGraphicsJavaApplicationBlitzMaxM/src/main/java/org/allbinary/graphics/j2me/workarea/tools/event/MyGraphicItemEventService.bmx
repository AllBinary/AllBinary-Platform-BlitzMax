' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools.event
' juses EventListenerList EventListener MyGraphicItemEventListener MyGraphicItemEvent Exception

Type MyGraphicItemEventService Extends JObject
    

    Method jinit_MyGraphicItemEventService:MyGraphicItemEventService()
        Return Self
    End Method
End Type

Type MyGraphicItemEventService_S
    Global jinst:MyGraphicItemEventService_S
    Field listenerList:EventListenerList
    Field DELETE_:String
    Field DESELECT:String
    Field SELECT_:String
    Field DUPLICATE:String
    Field ROTATE:String

    Function jc:MyGraphicItemEventService_S()
        If jinst = Null Then
            jinst = New MyGraphicItemEventService_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.listenerList = New EventListenerList.jinit_EventListenerList()
        Self.DELETE_ = "delete"
        Self.DESELECT = "deselect"
        Self.SELECT_ = "select"
        Self.DUPLICATE = "duplicate"
        Self.ROTATE = "rotate"
    End Method
    

    Function addListener(listener:MyGraphicItemEventListener)
        MyGraphicItemEventService_S.jc().listenerList.add(String(String(JR.className(listener))), EventListener(listener))
    End Function
    

    Function removeListener(listener:MyGraphicItemEventListener)
        MyGraphicItemEventService_S.jc().listenerList.remove(String(String(JR.className(listener))), EventListener(listener))
    End Function
    

    Function fire(evt:MyGraphicItemEvent)
        Local listeners:Object[] = MyGraphicItemEventService_S.jc().listenerList.getListenerList()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < listeners.Length
            If listeners[i] = JR.className(listeners[i + 1]) Then
                If (evt.getCommand()).Compare(MyGraphicItemEventService_S.jc().SELECT_) = 0 Then
                    (MyGraphicItemEventListener(listeners[i + 1])).highlight(evt)
                ElseIf (evt.getCommand()).Compare(MyGraphicItemEventService_S.jc().DESELECT) = 0 Then
                    (MyGraphicItemEventListener(listeners[i + 1])).deselect(evt)
                ElseIf (evt.getCommand()).Compare(MyGraphicItemEventService_S.jc().DELETE_) = 0 Then
                    (MyGraphicItemEventListener(listeners[i + 1])).delete_(evt)
                ElseIf (evt.getCommand()).Compare(MyGraphicItemEventService_S.jc().DUPLICATE) = 0 Then
                    (MyGraphicItemEventListener(listeners[i + 1])).duplicate(evt)
                ElseIf (evt.getCommand()).Compare(MyGraphicItemEventService_S.jc().ROTATE) = 0 Then
                    (MyGraphicItemEventListener(listeners[i + 1])).rotate(evt)
                End If
            End If
                i :+ 2
            Wend
        End If
    End Function
End Type

