' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.observer
' juses MotionGestureConfigurationFactory MotionGestureConfiguration ResolveCompleteMotionGestureListener NullCompleteMotionGestureReceiver CompleteMotionGestureListenerInterface

Type MotionGestureReceiveInterfaceFactory Extends JObject

    Method jinit_MotionGestureReceiveInterfaceFactory:MotionGestureReceiveInterfaceFactory()
        Return Self
    End Method
End Type

Type MotionGestureReceiveInterfaceFactory_S
    Global jinst:MotionGestureReceiveInterfaceFactory_S

    Function jc:MotionGestureReceiveInterfaceFactory_S()
        If jinst = Null Then
            jinst = New MotionGestureReceiveInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:CompleteMotionGestureListenerInterface()
        Local configuration:MotionGestureConfiguration = MotionGestureConfigurationFactory_S.getInstance()
        If (Not configuration.isExecutingActionsAllowed()) Then
            Return New NullCompleteMotionGestureReceiver.jinit_NullCompleteMotionGestureReceiver()
        Else
            Return New ResolveCompleteMotionGestureListener.jinit_ResolveCompleteMotionGestureListener()
        End If
        Return Null
    End Function
End Type

