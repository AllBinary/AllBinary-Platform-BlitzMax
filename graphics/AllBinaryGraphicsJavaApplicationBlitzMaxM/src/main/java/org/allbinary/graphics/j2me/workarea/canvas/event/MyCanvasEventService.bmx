' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.canvas.event
' juses EventListenerList EventListener MyCanvasEventListener MyCanvasEvent Exception

Type MyCanvasEventService Extends JObject
    

    Method jinit_MyCanvasEventService:MyCanvasEventService()
        Return Self
    End Method
End Type

Type MyCanvasEventService_S
    Global jinst:MyCanvasEventService_S
    Field listenerList:EventListenerList
    Field DELETE_:String
    Field DUPLICATE:String
    Field SELECT_:String
    Field ROTATE:String
    Field EXPLODE:String
    Field AUTOEXPLODE:String
    Field CENTER:String

    Function jc:MyCanvasEventService_S()
        If jinst = Null Then
            jinst = New MyCanvasEventService_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.listenerList = New EventListenerList.jinit_EventListenerList()
        Self.DELETE_ = "delete"
        Self.DUPLICATE = "duplicate"
        Self.SELECT_ = "select"
        Self.ROTATE = "rotate"
        Self.EXPLODE = "explode"
        Self.AUTOEXPLODE = "autoExplode"
        Self.CENTER = "center"
    End Method
    

    Function addListener(listener:MyCanvasEventListener)
        MyCanvasEventService_S.jc().listenerList.add(String(String(JR.className(listener))), EventListener(listener))
    End Function
    

    Function removeListener(listener:MyCanvasEventListener)
        MyCanvasEventService_S.jc().listenerList.remove(String(String(JR.className(listener))), EventListener(listener))
    End Function
    

    Function fire(evt:MyCanvasEvent)
        Local listeners:Object[] = MyCanvasEventService_S.jc().listenerList.getListenerList()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < listeners.Length
            If listeners[i] = JR.className(listeners[i + 1]) Then
                If (evt.getCommand()).Compare(MyCanvasEventService_S.jc().DELETE_) = 0 Then
                    (MyCanvasEventListener(listeners[i + 1])).delete_(evt)
                ElseIf (evt.getCommand()).Compare(MyCanvasEventService_S.jc().DUPLICATE) = 0 Then
                    (MyCanvasEventListener(listeners[i + 1])).duplicate(evt)
                ElseIf (evt.getCommand()).Compare(MyCanvasEventService_S.jc().SELECT_) = 0 Then
                    (MyCanvasEventListener(listeners[i + 1])).select_(evt)
                ElseIf (evt.getCommand()).Compare(MyCanvasEventService_S.jc().ROTATE) = 0 Then
                    (MyCanvasEventListener(listeners[i + 1])).rotate(evt)
                ElseIf (evt.getCommand()).Compare(MyCanvasEventService_S.jc().EXPLODE) = 0 Then
                    (MyCanvasEventListener(listeners[i + 1])).explode(evt)
                ElseIf (evt.getCommand()).Compare(MyCanvasEventService_S.jc().AUTOEXPLODE) = 0 Then
                    (MyCanvasEventListener(listeners[i + 1])).autoExplode(evt)
                ElseIf (evt.getCommand()).Compare(MyCanvasEventService_S.jc().CENTER) = 0 Then
                    (MyCanvasEventListener(listeners[i + 1])).center(evt)
                End If
            End If
                i :+ 2
            Wend
        End If
    End Function
End Type

