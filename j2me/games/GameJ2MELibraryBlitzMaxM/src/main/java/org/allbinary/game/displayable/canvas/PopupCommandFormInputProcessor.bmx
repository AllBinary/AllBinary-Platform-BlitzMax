' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses CommandFormInputProcessor BasicArrayList MyCanvas ScrollSelectionForm PopupMenuInputProcessor Exception MotionGestureEvent

Type PopupCommandFormInputProcessor Extends CommandFormInputProcessor
    

    Method jinit_PopupCommandFormInputProcessor:PopupCommandFormInputProcessor(gameKeyEventList:BasicArrayList, playerInputId:Int, gameCanvas:MyCanvas, form:ScrollSelectionForm, popupMenuInputProcessor_l:PopupMenuInputProcessor)
        Self.jinit_CommandFormInputProcessor(gameKeyEventList, playerInputId, gameCanvas, form)
        Return Self
    End Method
    

    Method processInput:Int(key:Int)
        Return Super.processInput(key)
    End Method
    

    Method processMotionInput(motionGestureEvent_l:MotionGestureEvent)
        Super.processMotionInput(motionGestureEvent_l)
    End Method
End Type

Type PopupCommandFormInputProcessor_S
    Global jinst:PopupCommandFormInputProcessor_S

    Function jc:PopupCommandFormInputProcessor_S()
        If jinst = Null Then
            jinst = New PopupCommandFormInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

