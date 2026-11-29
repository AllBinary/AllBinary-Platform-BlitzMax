' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses GeographicMapCellHistoryProgressBase NullUtil GeographicMapCellHistory

Type GeographicMapCellHistoryProgress Extends GeographicMapCellHistoryProgressBase
    Field totalVisitedArray_GeographicMapCellHistoryProgress:Int[]
    Field geographicMapCellHistoryArray_GeographicMapCellHistoryProgress:GeographicMapCellHistory[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeographicMapCellHistoryProgress()
        Self.totalVisitedArray_GeographicMapCellHistoryProgress = NullUtil_S.getInstance().NULL_INT_ARRAY
        Self.geographicMapCellHistoryArray_GeographicMapCellHistoryProgress = GeographicMapCellHistory_S.jc().NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY
    End Method
    

    Method jinit_GeographicMapCellHistoryProgress:GeographicMapCellHistoryProgress(geographicMapCellHistoryArray:GeographicMapCellHistory[])
        Self.jinit_GeographicMapCellHistoryProgressBase()
        Self.jfields_GeographicMapCellHistoryProgress()
        Self.geographicMapCellHistoryArray_GeographicMapCellHistoryProgress = geographicMapCellHistoryArray
        Self.init()
        Return Self
    End Method
    

    Method init()
        Self.totalVisitedArray_GeographicMapCellHistoryProgress = New Int[Self.geographicMapCellHistoryArray_GeographicMapCellHistoryProgress.Length]
    End Method
    

    Method isAnyProgress:Int()
        Local isProgressing:Int = False
        Local size:Int = Self.geographicMapCellHistoryArray_GeographicMapCellHistoryProgress.Length
        Local currentTotalVisited:Int = 0
        Local totalVisited:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            totalVisited = Self.geographicMapCellHistoryArray_GeographicMapCellHistoryProgress[index].getTotalVisited()
            currentTotalVisited = Self.totalVisitedArray_GeographicMapCellHistoryProgress[index]
            If currentTotalVisited < totalVisited Then
                isProgressing = True
                Self.totalVisitedArray_GeographicMapCellHistoryProgress[index] = totalVisited
            End If
                index :+ 1
            Wend
        End If
        Return isProgressing
    End Method
End Type

Type GeographicMapCellHistoryProgress_S
    Global jinst:GeographicMapCellHistoryProgress_S

    Function jc:GeographicMapCellHistoryProgress_S()
        If jinst = Null Then
            jinst = New GeographicMapCellHistoryProgress_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

