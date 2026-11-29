' Generated Code Do Not Modify
' package org.allbinary.input.media.image.capture
' juses BasicEventListenerInterface CapturedImageWorkerResultsEvent

Interface CapturedImageWorkerResultsListener Extends BasicEventListenerInterface
    Method onCaptureEvent(capturedimageworkerresultsevent_l:CapturedImageWorkerResultsEvent)
End Interface

Type CapturedImageWorkerResultsListener_S
    Global jinst:CapturedImageWorkerResultsListener_S

    Function jc:CapturedImageWorkerResultsListener_S()
        If jinst = Null Then
            jinst = New CapturedImageWorkerResultsListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

