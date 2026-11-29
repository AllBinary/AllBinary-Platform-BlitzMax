' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses PlayerGameInput BaseMotionGestureEventListener BasicArrayListD BasicArrayList NullCanvas Canvas MotionGestureEvent MyCanvas Exception

Type BasicMenuInputProcessor Extends PlayerGameInput Implements BaseMotionGestureEventListener
    Field motionGestureEventList:BasicArrayList
    Field canvas_BasicMenuInputProcessor_t:Canvas

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicMenuInputProcessor()
        Self.motionGestureEventList = New BasicArrayListD.jinit_BasicArrayListD()
        Self.canvas_BasicMenuInputProcessor_t = NullCanvas_S.jc().NULL_CANVAS
    End Method
    

    Method jinit_BasicMenuInputProcessor:BasicMenuInputProcessor(gameKeyEventList:BasicArrayList, playerInputId:Int, gameCanvas:Canvas)
        Self.jinit_PlayerGameInput(gameKeyEventList, New BasicArrayListD.jinit_BasicArrayListD(), playerInputId)
        Self.jfields_BasicMenuInputProcessor()
        Self.canvas_BasicMenuInputProcessor_t = gameCanvas
        Return Self
    End Method
    

    Method onMotionGestureEvent(motionGestureEvent_l:MotionGestureEvent)
        Self.motionGestureEventList.add(motionGestureEvent_l)
    End Method
    

    Method onScrolledMotionGestureEvent(motionGestureEvent_l:MotionGestureEvent)
    End Method
    

    Method setCanvas(canvas_l:MyCanvas)
        Self.canvas_BasicMenuInputProcessor_t = canvas_l
    End Method
    

    Method getCanvas:MyCanvas()
        Return MyCanvas(Self.canvas_BasicMenuInputProcessor_t)
    End Method
    

    Method processInputList:Int()
        Return -1
    End Method
End Type

Type BasicMenuInputProcessor_S
    Global jinst:BasicMenuInputProcessor_S

    Function jc:BasicMenuInputProcessor_S()
        If jinst = Null Then
            jinst = New BasicMenuInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

