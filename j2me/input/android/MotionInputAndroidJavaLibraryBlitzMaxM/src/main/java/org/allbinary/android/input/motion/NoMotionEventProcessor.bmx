' Generated Code Do Not Modify
' package org.allbinary.android.input.motion
' juses MotionEventProcessor

Type NoMotionEventProcessor Extends MotionEventProcessor

    Method jinit_NoMotionEventProcessor:NoMotionEventProcessor()
        Self.jinit_MotionEventProcessor()
        Return Self
    End Method
End Type

Type NoMotionEventProcessor_S
    Global jinst:NoMotionEventProcessor_S
    Field SINGLETON:MotionEventProcessor

    Function jc:NoMotionEventProcessor_S()
        If jinst = Null Then
            jinst = New NoMotionEventProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New MotionEventProcessor.jinit_MotionEventProcessor()
    End Method
    

    Function getInstance:MotionEventProcessor()
        Return NoMotionEventProcessor_S.jc().SINGLETON
    End Function
End Type

