' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses BasicMenuInputProcessor BasicArrayListUtil NullCanvas GameKeyEvent MotionGestureEvent

Type NoMenuInputProcessor Extends BasicMenuInputProcessor
    

    Method jinit_NoMenuInputProcessor:NoMenuInputProcessor()
        Self.jinit_BasicMenuInputProcessor(BasicArrayListUtil_S.getInstance().getImmutableInstance(), -1, NullCanvas_S.jc().NULL_CANVAS)
        Return Self
    End Method
    

    Method onDownGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method onUpGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method onMotionGestureEvent(motionGestureEvent_l:MotionGestureEvent)
    End Method
End Type

Type NoMenuInputProcessor_S
    Global jinst:NoMenuInputProcessor_S
    Field SINGLETON:NoMenuInputProcessor

    Function jc:NoMenuInputProcessor_S()
        If jinst = Null Then
            jinst = New NoMenuInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New NoMenuInputProcessor.jinit_NoMenuInputProcessor()
    End Method
    

    Function getInstance:NoMenuInputProcessor()
        Return NoMenuInputProcessor_S.jc().SINGLETON
    End Function
End Type

