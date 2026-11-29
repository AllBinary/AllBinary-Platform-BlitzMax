' Generated Code Do Not Modify
' package org.allbinary.android.input.motion
' juses MotionEvent Exception

Type MotionEventProcessor Extends JObject
    

    Method jinit_MotionEventProcessor:MotionEventProcessor()
        Return Self
    End Method
    

    Method process(motionEvent_l:MotionEvent)
    End Method
End Type

Type MotionEventProcessor_S
    Global jinst:MotionEventProcessor_S

    Function jc:MotionEventProcessor_S()
        If jinst = Null Then
            jinst = New MotionEventProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

