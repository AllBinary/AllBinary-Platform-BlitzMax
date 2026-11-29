' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison
' juses BasicEventListenerInterface ImageComparisonResultsEvent

Interface ImageComparisonResultsListener Extends BasicEventListenerInterface
    Method onImageComparisonResultsEvent(imageComparisonResultsEvent_l:ImageComparisonResultsEvent)
End Interface

Type ImageComparisonResultsListener_S
    Global jinst:ImageComparisonResultsListener_S

    Function jc:ImageComparisonResultsListener_S()
        If jinst = Null Then
            jinst = New ImageComparisonResultsListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

