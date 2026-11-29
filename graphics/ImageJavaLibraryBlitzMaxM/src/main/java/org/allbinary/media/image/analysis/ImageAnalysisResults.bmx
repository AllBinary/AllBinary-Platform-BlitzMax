' Generated Code Do Not Modify
' package org.allbinary.media.image.analysis
' juses ImageColorRangeResults ImageColorResults

Type ImageAnalysisResults Extends JObject
    Field imageColorRangeResults_ImageAnalysisResults_t:ImageColorRangeResults
    Field imageColorResults_ImageAnalysisResults_t:ImageColorResults
    Field averageAmbientLevel_ImageAnalysisResults:Float
    

    Method jinit_ImageAnalysisResults:ImageAnalysisResults()
        Self.imageColorRangeResults_ImageAnalysisResults_t = New ImageColorRangeResults.jinit_ImageColorRangeResults()
        Self.imageColorResults_ImageAnalysisResults_t = New ImageColorResults.jinit_ImageColorResults()
        Return Self
    End Method
    

    Method getImageColorRangeResults:ImageColorRangeResults()
        Return Self.imageColorRangeResults_ImageAnalysisResults_t
    End Method
    

    Method setImageColorRangeResults(imageColorRangeResults_l:ImageColorRangeResults)
        Self.imageColorRangeResults_ImageAnalysisResults_t = imageColorRangeResults_l
    End Method
    

    Method getAverageAmbientLevel:Float()
        Return Self.averageAmbientLevel_ImageAnalysisResults
    End Method
    

    Method setAverageAmbientLevel(averageAmbientLevel:Float)
        Self.averageAmbientLevel_ImageAnalysisResults = averageAmbientLevel
    End Method
    

    Method getImageColorResults:ImageColorResults()
        Return Self.imageColorResults_ImageAnalysisResults_t
    End Method
    

    Method setImageColorResults(imageColorResults_l:ImageColorResults)
        Self.imageColorResults_ImageAnalysisResults_t = imageColorResults_l
    End Method
End Type

Type ImageAnalysisResults_S
    Global jinst:ImageAnalysisResults_S

    Function jc:ImageAnalysisResults_S()
        If jinst = Null Then
            jinst = New ImageAnalysisResults_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

