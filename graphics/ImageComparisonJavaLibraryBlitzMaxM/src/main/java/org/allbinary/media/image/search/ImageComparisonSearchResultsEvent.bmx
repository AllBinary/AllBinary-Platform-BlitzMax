' Generated Code Do Not Modify
' package org.allbinary.media.image.search
' juses AllBinaryEventObject ImageComparisonSearch

Type ImageComparisonSearchResultsEvent Extends AllBinaryEventObject
    Field imageComparisonSearch_ImageComparisonSearchResultsEvent_t:ImageComparisonSearch
    

    Method jinit_ImageComparisonSearchResultsEvent:ImageComparisonSearchResultsEvent(anyType:Object, imageComparisonSearch_l:ImageComparisonSearch)
        Self.jinit_AllBinaryEventObject(anyType)
        Self.setImageComparisonSearch(imageComparisonSearch_l)
        Return Self
    End Method
    

    Method getImageComparisonSearch:ImageComparisonSearch()
        Return Self.imageComparisonSearch_ImageComparisonSearchResultsEvent_t
    End Method
    

    Method setImageComparisonSearch(imageComparisonSearch_l:ImageComparisonSearch)
        Self.imageComparisonSearch_ImageComparisonSearchResultsEvent_t = imageComparisonSearch_l
    End Method
End Type

Type ImageComparisonSearchResultsEvent_S
    Global jinst:ImageComparisonSearchResultsEvent_S

    Function jc:ImageComparisonSearchResultsEvent_S()
        If jinst = Null Then
            jinst = New ImageComparisonSearchResultsEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

