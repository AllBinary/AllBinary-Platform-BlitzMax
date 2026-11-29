' Generated Code Do Not Modify
' package org.allbinary.input.media.image.capture
' juses RunnableInterface BasicEventHandlerInterface

Interface CaptureWorkerInterface Extends RunnableInterface, BasicEventHandlerInterface
End Interface

Type CaptureWorkerInterface_S
    Global jinst:CaptureWorkerInterface_S

    Function jc:CaptureWorkerInterface_S()
        If jinst = Null Then
            jinst = New CaptureWorkerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

