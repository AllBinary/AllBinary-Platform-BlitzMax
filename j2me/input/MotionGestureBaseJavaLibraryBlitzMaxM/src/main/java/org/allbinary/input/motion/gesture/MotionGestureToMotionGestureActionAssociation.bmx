' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture
' juses BasicArrayList CompleteMotionGestureInputEvent

Type MotionGestureToMotionGestureActionAssociation Extends JObject
    Field list_MotionGestureToMotionGestureActionAssociation_t:BasicArrayList
    Field motionGestureAction_MotionGestureToMotionGestureActionAssociation:CompleteMotionGestureInputEvent
    

    Method jinit_MotionGestureToMotionGestureActionAssociation:MotionGestureToMotionGestureActionAssociation(list:BasicArrayList, commandAction:CompleteMotionGestureInputEvent)
        Self.list_MotionGestureToMotionGestureActionAssociation_t = list
        Self.motionGestureAction_MotionGestureToMotionGestureActionAssociation = commandAction
        Return Self
    End Method
    

    Method getMotionGesture:BasicArrayList()
        Return Self.list_MotionGestureToMotionGestureActionAssociation_t
    End Method
    

    Method setMotionGestures(list:BasicArrayList)
        Self.list_MotionGestureToMotionGestureActionAssociation_t = list
    End Method
    

    Method getCommandAction:CompleteMotionGestureInputEvent()
        Return Self.motionGestureAction_MotionGestureToMotionGestureActionAssociation
    End Method
    

    Method setMotionGestureAction(commandAction:CompleteMotionGestureInputEvent)
        Self.motionGestureAction_MotionGestureToMotionGestureActionAssociation = commandAction
    End Method
    

    Method isMotionGestureArrayEquals:Int(aList:BasicArrayList)
        Local size:Int = aList.size()
        If Self.list_MotionGestureToMotionGestureActionAssociation_t.size() <> size Then
            Return False
        End If
        If 1 Then
            Local i:Int = size - 1
            #jl1
            While i >= 0
            If aList.objectArray[i] <> Self.list_MotionGestureToMotionGestureActionAssociation_t.objectArray[i] Then
                Return False
            End If
                i :- 1
            Wend
        End If
        Return True
    End Method
End Type

Type MotionGestureToMotionGestureActionAssociation_S
    Global jinst:MotionGestureToMotionGestureActionAssociation_S

    Function jc:MotionGestureToMotionGestureActionAssociation_S()
        If jinst = Null Then
            jinst = New MotionGestureToMotionGestureActionAssociation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

