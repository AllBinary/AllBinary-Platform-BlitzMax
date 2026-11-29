' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison
' juses AllBinaryEventObject ImageComparisonResult

Type ImageComparisonResultsEvent Extends AllBinaryEventObject
    Field imageComparisonResult_ImageComparisonResultsEvent_t:ImageComparisonResult
    

    Method jinit_ImageComparisonResultsEvent:ImageComparisonResultsEvent(anyType:Object, imageComparisonInfo:ImageComparisonResult)
        Self.jinit_AllBinaryEventObject(anyType)
        Self.setImageComparisonResult(imageComparisonInfo)
        Return Self
    End Method
    

    Method getImageComparisonResult:ImageComparisonResult()
        Return Self.imageComparisonResult_ImageComparisonResultsEvent_t
    End Method
    

    Method setImageComparisonResult(imageComparisonResult_l:ImageComparisonResult)
        Self.imageComparisonResult_ImageComparisonResultsEvent_t = imageComparisonResult_l
    End Method
End Type

Type ImageComparisonResultsEvent_S
    Global jinst:ImageComparisonResultsEvent_S

    Function jc:ImageComparisonResultsEvent_S()
        If jinst = Null Then
            jinst = New ImageComparisonResultsEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

