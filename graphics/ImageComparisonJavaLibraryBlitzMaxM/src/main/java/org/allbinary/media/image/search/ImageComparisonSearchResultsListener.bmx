' Generated Code Do Not Modify
' package org.allbinary.media.image.search
' juses BasicEventListenerInterface ImageComparisonSearchResultsEvent

Interface ImageComparisonSearchResultsListener Extends BasicEventListenerInterface
    Method onImageComparisonResultsEvent(imageComparisonSearchResultsEvent_l:ImageComparisonSearchResultsEvent)
End Interface

Type ImageComparisonSearchResultsListener_S
    Global jinst:ImageComparisonSearchResultsListener_S

    Function jc:ImageComparisonSearchResultsListener_S()
        If jinst = Null Then
            jinst = New ImageComparisonSearchResultsListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

